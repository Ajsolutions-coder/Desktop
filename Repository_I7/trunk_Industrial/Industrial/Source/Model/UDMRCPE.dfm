object DMRCPE: TDMRCPE
  OldCreateOrder = False
  Height = 528
  Width = 1008
  object fdtrnsRCPE: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 32
  end
  object fdqryTB_RCPE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_rcpe.rcpe_empresa,'
      '    tb_rcpe.rcpe_id,'
      '    tb_rcpe.rcpe_usuario,'
      '    tb_rcpe.rcpe_dt_emissao,'
      '    tb_rcpe.rcpe_dt_lancamento,'
      '    tb_rcpe.rcpe_mes,'
      '    tb_rcpe.rcpe_ano,'
      '    tb_rcpe.rcpe_dt_inicial,'
      '    tb_rcpe.rcpe_dt_final,'
      '    tb_rcpe.rcpe_status,'
      '    tb_rcpe.rcpe_total_entradas,'
      '    tb_rcpe.rcpe_total_saidas'
      'from tb_rcpe'
      'where '
      '   ('
      '      (tb_rcpe.rcpe_empresa = :rcpe_empresa)'
      '   and '
      '      (tb_rcpe.rcpe_id = :rcpe_id)'
      '   )')
    Left = 192
    Top = 88
    ParamData = <
      item
        Name = 'RCPE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCPE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_RCPERCPE_EMPRESA: TIntegerField
      FieldName = 'RCPE_EMPRESA'
      Origin = 'RCPE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RCPERCPE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RCPE_ID'
      Origin = 'RCPE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_RCPERCPE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RCPE_USUARIO'
      Origin = 'RCPE_USUARIO'
    end
    object fdqryTB_RCPERCPE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RCPE_DT_EMISSAO'
      Origin = 'RCPE_DT_EMISSAO'
    end
    object fdqryTB_RCPERCPE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'RCPE_DT_LANCAMENTO'
      Origin = 'RCPE_DT_LANCAMENTO'
    end
    object fdqryTB_RCPERCPE_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'RCPE_MES'
      Origin = 'RCPE_MES'
    end
    object fdqryTB_RCPERCPE_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'RCPE_ANO'
      Origin = 'RCPE_ANO'
    end
    object fdqryTB_RCPERCPE_DT_INICIAL: TDateField
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'RCPE_DT_INICIAL'
      Origin = 'RCPE_DT_INICIAL'
    end
    object fdqryTB_RCPERCPE_DT_FINAL: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'RCPE_DT_FINAL'
      Origin = 'RCPE_DT_FINAL'
    end
    object fdqryTB_RCPERCPE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RCPE_STATUS'
      Origin = 'RCPE_STATUS'
      Size = 1
    end
    object fdqryTB_RCPERCPE_TOTAL_ENTRADAS: TBCDField
      DisplayLabel = 'Total Entradas'
      FieldName = 'RCPE_TOTAL_ENTRADAS'
      Origin = 'RCPE_TOTAL_ENTRADAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_RCPERCPE_TOTAL_SAIDAS: TBCDField
      DisplayLabel = 'Total Sa'#237'das'
      FieldName = 'RCPE_TOTAL_SAIDAS'
      Origin = 'RCPE_TOTAL_SAIDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_RCPE: TDataSource
    DataSet = fdqryTB_RCPE
    Left = 192
    Top = 136
  end
  object fdqryLISTA_RCPE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_rcpe.rcpe_empresa,'
      '    tb_rcpe.rcpe_id,'
      '    tb_rcpe.rcpe_usuario,'
      '    tb_rcpe.rcpe_dt_emissao,'
      '    tb_rcpe.rcpe_dt_lancamento,'
      '    tb_rcpe.rcpe_mes,'
      '    tb_rcpe.rcpe_ano,'
      '    tb_rcpe.rcpe_dt_inicial,'
      '    tb_rcpe.rcpe_dt_final,'
      '    tb_rcpe.rcpe_status,'
      '    tb_rcpe.rcpe_total_entradas,'
      '    tb_rcpe.rcpe_total_saidas'
      'from tb_rcpe'
      'where '
      '   ('
      '      (tb_rcpe.rcpe_empresa = :rcpe_empresa)'
      '   )'
      'order by tb_rcpe.rcpe_id desc ')
    Left = 72
    Top = 88
    ParamData = <
      item
        Name = 'RCPE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_RCPERCPE_EMPRESA: TIntegerField
      FieldName = 'RCPE_EMPRESA'
      Origin = 'RCPE_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPERCPE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'RCPE_ID'
      Origin = 'RCPE_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPERCPE_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'RCPE_USUARIO'
      Origin = 'RCPE_USUARIO'
    end
    object fdqryLISTA_RCPERCPE_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'RCPE_DT_EMISSAO'
      Origin = 'RCPE_DT_EMISSAO'
    end
    object fdqryLISTA_RCPERCPE_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'RCPE_DT_LANCAMENTO'
      Origin = 'RCPE_DT_LANCAMENTO'
    end
    object fdqryLISTA_RCPERCPE_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'RCPE_MES'
      Origin = 'RCPE_MES'
    end
    object fdqryLISTA_RCPERCPE_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'RCPE_ANO'
      Origin = 'RCPE_ANO'
    end
    object fdqryLISTA_RCPERCPE_DT_INICIAL: TDateField
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'RCPE_DT_INICIAL'
      Origin = 'RCPE_DT_INICIAL'
    end
    object fdqryLISTA_RCPERCPE_DT_FINAL: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'RCPE_DT_FINAL'
      Origin = 'RCPE_DT_FINAL'
    end
    object fdqryLISTA_RCPERCPE_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'RCPE_STATUS'
      Origin = 'RCPE_STATUS'
      Size = 1
    end
    object fdqryLISTA_RCPERCPE_TOTAL_ENTRADAS: TBCDField
      DisplayLabel = 'Total Entradas'
      FieldName = 'RCPE_TOTAL_ENTRADAS'
      Origin = 'RCPE_TOTAL_ENTRADAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPERCPE_TOTAL_SAIDAS: TBCDField
      DisplayLabel = 'Total Sa'#237'das'
      FieldName = 'RCPE_TOTAL_SAIDAS'
      Origin = 'RCPE_TOTAL_SAIDAS'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_RCPE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_RCPE
    Left = 72
    Top = 136
  end
  object fdqryLISTA_RCPE_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_rcpe_produto.rcpep_empresa,'
      '    tb_rcpe_produto.rcpep_rcpe,'
      '    tb_rcpe_produto.rcpep_produto,'
      '    tb_rcpe_produto.rcpep_total_ent,'
      '    tb_rcpe_produto.rcpep_total_saida,'
      '    tb_rcpe_produto.rcpep_ncm,'
      '    tb_rcpe_produto.rcpep_un,'
      '    tb_rcpe_produto.rcpep_estoque_ant,'
      '    tb_rcpe_produto.rcpep_estoque,'
      '    tb_rcpe_produto.rcpep_valor_un,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_preco_custo,'
      '    tb_produto.prd_lucro,'
      '    tb_produto.prd_tipo_produto'
      'from tb_rcpe_produto'
      
        '   left outer join tb_produto on (tb_rcpe_produto.rcpep_empresa ' +
        '= tb_produto.prd_empresa) and (tb_rcpe_produto.rcpep_produto = t' +
        'b_produto.prd_id)'
      'where '
      '   ('
      '      (tb_rcpe_produto.rcpep_empresa = :rcpep_empresa)'
      '   and '
      '      (tb_rcpe_produto.rcpep_rcpe = :rcpep_rcpe)'
      '   )'
      'order by tb_rcpe_produto.rcpep_produto')
    Left = 328
    Top = 88
    ParamData = <
      item
        Name = 'RCPEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCPEP_RCPE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RCPE_PRODUTORCPEP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RCPEP_EMPRESA'
      Origin = 'RCPEP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_RCPE: TIntegerField
      DisplayLabel = 'RCPE'
      FieldName = 'RCPEP_RCPE'
      Origin = 'RCPEP_RCPE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'RCPEP_PRODUTO'
      Origin = 'RCPEP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_ENT: TBCDField
      DisplayLabel = 'Total Entradas'
      FieldName = 'RCPEP_TOTAL_ENT'
      Origin = 'RCPEP_TOTAL_ENT'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_TOTAL_SAIDA: TBCDField
      DisplayLabel = 'Total Sa'#237'das'
      FieldName = 'RCPEP_TOTAL_SAIDA'
      Origin = 'RCPEP_TOTAL_SAIDA'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_PRODUTOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_RCPE_PRODUTOPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'RCPEP_NCM'
      Origin = 'RCPEP_NCM'
      Size = 8
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_UN: TStringField
      DisplayLabel = 'UN'
      FieldName = 'RCPEP_UN'
      Origin = 'RCPEP_UN'
      Size = 3
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE_ANT: TBCDField
      DisplayLabel = 'Estoque Anterior'
      FieldName = 'RCPEP_ESTOQUE_ANT'
      Origin = 'RCPEP_ESTOQUE_ANT'
      DisplayFormat = ',0.000'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_ESTOQUE: TBCDField
      DisplayLabel = 'Estoque'
      FieldName = 'RCPEP_ESTOQUE'
      Origin = 'RCPEP_ESTOQUE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_PRODUTORCPEP_VALOR_UN: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio Base'
      FieldName = 'RCPEP_VALOR_UN'
      Origin = 'RCPEP_VALOR_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RCPE_PRODUTOPRD_PRECO_VENDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_RCPE_PRODUTOPRD_PRECO_CUSTO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_PRECO_CUSTO'
      Origin = 'PRD_PRECO_CUSTO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_RCPE_PRODUTOPRD_LUCRO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_LUCRO'
      Origin = 'PRD_LUCRO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_RCPE_PRODUTO: TDataSource
    DataSet = fdqryLISTA_RCPE_PRODUTO
    Left = 328
    Top = 136
  end
  object fdqryLISTA_RCPE_MOVIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_rcpe_movimentos.rcpem_empresa,'
      '    tb_rcpe_movimentos.rcpem_rcpe,'
      '    tb_rcpe_movimentos.rcpem_produto,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_ncm,'
      '    tb_rcpe_movimentos.rcpem_seq,'
      '    tb_rcpe_movimentos.rcpem_esp,'
      '    tb_rcpe_movimentos.rcpem_serie,'
      '    tb_rcpe_movimentos.rcpem_numero,'
      '    tb_rcpe_movimentos.rcpem_data,'
      '    tb_rcpe_movimentos.rcpem_cfop,'
      '    tb_rcpe_movimentos.rcpem_saida_ent,'
      '    tb_rcpe_movimentos.rcpem_cod,'
      '    tb_rcpe_movimentos.rcpem_qtde,'
      '    tb_rcpe_movimentos.rcpem_valor,'
      '    tb_rcpe_movimentos.rcpem_valor_ipi,'
      '    tb_rcpe_movimentos.rcpem_estoque,'
      '    tb_rcpe_movimentos.rcpem_valor_un,'
      '    tb_rcpe_movimentos.rcpem_obs,'
      '    tb_rcpe.rcpe_dt_inicial,'
      '    tb_rcpe_produto.rcpep_estoque_ant'
      'from tb_rcpe_movimentos'
      
        '   left outer join tb_empresa on (tb_rcpe_movimentos.rcpem_empre' +
        'sa = tb_empresa.emp_id)'
      
        '   left outer join tb_produto on (tb_rcpe_movimentos.rcpem_empre' +
        'sa = tb_produto.prd_empresa) and (tb_rcpe_movimentos.rcpem_produ' +
        'to = tb_produto.prd_id)'
      
        '   left outer join tb_rcpe on (tb_rcpe_movimentos.rcpem_empresa ' +
        '= tb_rcpe.rcpe_empresa) and (tb_rcpe_movimentos.rcpem_rcpe = tb_' +
        'rcpe.rcpe_id)'
      
        '   left outer join tb_rcpe_produto on (tb_rcpe_movimentos.rcpem_' +
        'empresa = tb_rcpe_produto.rcpep_empresa) and (tb_rcpe_movimentos' +
        '.rcpem_rcpe = tb_rcpe_produto.rcpep_rcpe) and (tb_rcpe_movimento' +
        's.rcpem_produto = tb_rcpe_produto.rcpep_produto)'
      'where '
      '   ('
      '      (tb_rcpe_movimentos.rcpem_empresa = :rcpem_empresa)'
      '   and '
      '      (tb_rcpe_movimentos.rcpem_rcpe = :rcpem_rcpe)'
      '   and'
      '      (tb_rcpe_movimentos.rcpem_saida_ent <> '#39'I'#39')'
      '   )'
      
        'order by tb_rcpe_movimentos.rcpem_produto, tb_rcpe_movimentos.rc' +
        'pem_data, tb_rcpe_movimentos.rcpem_saida_ent, tb_rcpe_movimentos' +
        '.rcpem_seq')
    Left = 504
    Top = 88
    ParamData = <
      item
        Name = 'RCPEM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCPEM_RCPE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'RCPEM_EMPRESA'
      Origin = 'RCPEM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_RCPE: TIntegerField
      DisplayLabel = 'RCPE'
      FieldName = 'RCPEM_RCPE'
      Origin = 'RCPEM_RCPE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'RCPEM_PRODUTO'
      Origin = 'RCPEM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SEQ: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'RCPEM_SEQ'
      Origin = 'RCPEM_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESP: TStringField
      DisplayLabel = 'Esp'
      FieldName = 'RCPEM_ESP'
      Origin = 'RCPEM_ESP'
      Size = 3
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_NUMERO: TIntegerField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'RCPEM_NUMERO'
      Origin = 'RCPEM_NUMERO'
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_DATA: TDateField
      DisplayLabel = 'Data'
      FieldName = 'RCPEM_DATA'
      Origin = 'RCPEM_DATA'
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_CFOP: TStringField
      DisplayLabel = 'CFOP'
      FieldName = 'RCPEM_CFOP'
      Origin = 'RCPEM_CFOP'
      Size = 4
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT: TStringField
      DisplayLabel = 'E/S'
      FieldName = 'RCPEM_SAIDA_ENT'
      Origin = 'RCPEM_SAIDA_ENT'
      Size = 2
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_COD: TIntegerField
      DisplayLabel = 'C'#243'd.'
      FieldName = 'RCPEM_COD'
      Origin = 'RCPEM_COD'
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_QTDE: TBCDField
      DisplayLabel = 'Quantidade'
      FieldName = 'RCPEM_QTDE'
      Origin = 'RCPEM_QTDE'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR: TBCDField
      DisplayLabel = 'Valor'
      FieldName = 'RCPEM_VALOR'
      Origin = 'RCPEM_VALOR'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_IPI: TBCDField
      DisplayLabel = 'Valor IPI'
      FieldName = 'RCPEM_VALOR_IPI'
      Origin = 'RCPEM_VALOR_IPI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_ESTOQUE: TBCDField
      DisplayLabel = 'Estoque'
      FieldName = 'RCPEM_ESTOQUE'
      Origin = 'RCPEM_ESTOQUE'
      DisplayFormat = ',0.000'
      EditFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_OBS: TBlobField
      DisplayLabel = 'Observa'#231#227'o'
      FieldName = 'RCPEM_OBS'
      Origin = 'RCPEM_OBS'
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_SERIE: TStringField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'RCPEM_SERIE'
      Origin = 'RCPEM_SERIE'
      Size = 3
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEM_VALOR_UN: TBCDField
      DisplayLabel = 'Valor Unit'#225'rio Base'
      FieldName = 'RCPEM_VALOR_UN'
      Origin = 'RCPEM_VALOR_UN'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryLISTA_RCPE_MOVIMENTOSEMP_RAZAO_SOCIAL: TStringField
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      Size = 80
    end
    object fdqryLISTA_RCPE_MOVIMENTOSEMP_CNPJ: TStringField
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      Size = 18
    end
    object fdqryLISTA_RCPE_MOVIMENTOSEMP_IE: TStringField
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      Size = 18
    end
    object fdqryLISTA_RCPE_MOVIMENTOSPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryLISTA_RCPE_MOVIMENTOSPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_RCPE_MOVIMENTOSPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPEP_ESTOQUE_ANT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RCPEP_ESTOQUE_ANT'
      Origin = 'RCPEP_ESTOQUE_ANT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_RCPE_MOVIMENTOSRCPE_DT_INICIAL: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'RCPE_DT_INICIAL'
      Origin = 'RCPE_DT_INICIAL'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsLISTA_RCPE_MOVIMENTOS: TDataSource
    DataSet = fdqryLISTA_RCPE_MOVIMENTOS
    Left = 504
    Top = 136
  end
  object fdqryLISTA_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_produto_tributo.prdt_produto,'
      '    tb_produto.prd_ncm,'
      '    tb_produto.prd_tipo_produto,'
      '    tb_produto.prd_un_venda'
      'from tb_produto'
      
        '   inner join tb_produto_tributo on (tb_produto.prd_empresa = tb' +
        '_produto_tributo.prdt_empresa) and (tb_produto.prd_id = tb_produ' +
        'to_tributo.prdt_produto)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '   and '
      '      (tb_produto_tributo.prdt_emite_rcpe = '#39'S'#39')'
      '   and not exists(select'
      
        '                    tb_rcpe_produto.rcpep_produto               ' +
        '   '
      '                  from tb_rcpe_produto'
      '                  where'
      
        '                   (tb_rcpe_produto.rcpep_empresa = :prd_empresa' +
        ')'
      '                   and '
      '                      (tb_rcpe_produto.rcpep_rcpe = :rcpep_rcpe)'
      '                     and '
      
        '                      (tb_rcpe_produto.rcpep_produto = tb_produt' +
        'o_tributo.prdt_produto)'
      '                  )'
      '   )')
    Left = 72
    Top = 185
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCPEP_RCPE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PRODUTOPRDT_PRODUTO: TIntegerField
      FieldName = 'PRDT_PRODUTO'
      Origin = 'PRDT_PRODUTO'
      Required = True
    end
    object fdqryLISTA_PRODUTOPRD_NCM: TStringField
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      Size = 8
    end
    object fdqryLISTA_PRODUTOPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryLISTA_PRODUTOPRD_TIPO_PRODUTO: TStringField
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      Size = 1
    end
  end
  object fdqryLISTA_MOV_PRODUTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_produto_movimento_nf.pmnf_tipo,'
      '    tb_produto_movimento_nf.pmnf_sequencia,'
      '    tb_produto_movimento_nf.pmnf_dt_movimento,'
      '    tb_produto_movimento_nf.pmnf_quantidade,'
      '    tb_produto_movimento_nf.pmnf_origem_numero,'
      '    tb_produto_movimento_nf.pmnf_origem_movimento,'
      
        '    case tb_produto_movimento_nf.pmnf_origem_movimento when '#39'ORD' +
        '.PROD'#39' then '#39#39
      
        '                                                       when '#39'NOT' +
        'A'#39' then tb_nota_fiscal_item.nfi_cfop'
      '    end as cfop,'
      
        '    case tb_produto_movimento_nf.pmnf_origem_movimento when '#39'ORD' +
        '.PROD'#39' then 0'
      
        '                                                       when '#39'NOT' +
        'A'#39' then tb_nota_fiscal_item.nfi_valor_total'
      '    end as valor_total,'
      '    coalesce(tb_nota_fiscal_item.nfi_ipi_valor, 0) as valor_ipi,'
      
        '    case tb_produto_movimento_nf.pmnf_origem_movimento when '#39'ORD' +
        '.PROD'#39' then '#39#39
      
        '                                                       when '#39'NOT' +
        'A'#39' then tb_nota_fiscal.nf_serie'
      '    end as serie,'
      
        '    case tb_produto_movimento_nf.pmnf_origem_movimento when '#39'ORD' +
        '.PROD'#39' then tb_produto_movimento_nf.pmnf_origem_numero'
      
        '                                                       when '#39'NOT' +
        'A'#39' then tb_nota_fiscal.nf_numero'
      '    end as numero,'
      '    case tb_nota_fiscal.nf_emitir_receber when '#39'R'#39' then 2'
      '                                                   else 1'
      '    end as cod,'
      
        '    case tb_produto_movimento_nf.pmnf_origem_movimento when '#39'ORD' +
        '.PROD'#39' then tb_ordem_producao.op_status'
      
        '                                                       when '#39'NOT' +
        'A'#39' then tb_nota_fiscal.nf_status'
      '    end as status,'
      '    tb_produto.prd_tipo_produto'
      'from tb_produto_movimento_nf'
      
        '   left outer join tb_produto on (tb_produto_movimento_nf.pmnf_e' +
        'mpresa = tb_produto.prd_empresa) and (tb_produto_movimento_nf.pm' +
        'nf_produto = tb_produto.prd_id)'
      
        '   left outer join tb_nota_fiscal_item on (tb_produto_movimento_' +
        'nf.pmnf_origem_movimento = '#39'NOTA'#39') and (tb_produto_movimento_nf.' +
        'pmnf_empresa = tb_nota_fiscal_item.nfi_empresa) and (tb_produto_' +
        'movimento_nf.pmnf_origem_numero = tb_nota_fiscal_item.nfi_nota_f' +
        'iscal) and (tb_produto_movimento_nf.pmnf_origem_item = tb_nota_f' +
        'iscal_item.nfi_sequencia)'
      
        '   left outer join tb_nota_fiscal on (tb_produto_movimento_nf.pm' +
        'nf_origem_movimento = '#39'NOTA'#39') and (tb_nota_fiscal_item.nfi_empre' +
        'sa = tb_nota_fiscal.nf_empresa) and (tb_nota_fiscal_item.nfi_not' +
        'a_fiscal = tb_nota_fiscal.nf_id)'
      
        '   left outer join tb_ordem_producao on (tb_produto_movimento_nf' +
        '.pmnf_origem_movimento = '#39'ORD.PROD'#39') and (tb_produto_movimento_n' +
        'f.pmnf_empresa = tb_ordem_producao.op_empresa) and (tb_produto_m' +
        'ovimento_nf.pmnf_origem_numero = tb_ordem_producao.op_id)'
      
        '   left outer join tb_ordem_producao_item on (tb_produto_movimen' +
        'to_nf.pmnf_origem_movimento = '#39'ORD.PROD'#39') and (tb_produto_movime' +
        'nto_nf.pmnf_empresa = tb_ordem_producao_item.opi_empresa) and (t' +
        'b_produto_movimento_nf.pmnf_origem_numero = tb_ordem_producao_it' +
        'em.opi_ordem_producao) and (tb_produto_movimento_nf.pmnf_produto' +
        ' = tb_ordem_producao_item.opi_produto)'
      ''
      'where '
      '   ('
      '      (tb_produto_movimento_nf.pmnf_empresa = :pmnf_empresa)'
      '   and '
      '      (tb_produto_movimento_nf.pmnf_produto = :pmnf_produto)'
      '   and '
      
        '      (tb_produto_movimento_nf.pmnf_dt_movimento between :data_i' +
        'nicial and :data_final)'
      '   and '
      
        '      (case tb_produto_movimento_nf.pmnf_origem_movimento when '#39 +
        'ORD.PROD'#39' then tb_ordem_producao.op_status'
      
        '                                                       when '#39'NOT' +
        'A'#39' then tb_nota_fiscal.nf_status'
      '    end  <> '#39'C'#39')'
      '   and'
      '      ('
      
        '        (tb_produto_movimento_nf.pmnf_origem_movimento = '#39'ORD.PR' +
        'OD'#39')'
      '       or'
      '        (tb_produto_movimento_nf.pmnf_origem_movimento = '#39'NOTA'#39')'
      '      )'
      '   )'
      
        'order by tb_produto_movimento_nf.pmnf_dt_movimento, tb_produto_m' +
        'ovimento_nf.pmnf_tipo, tb_produto_movimento_nf.pmnf_sequencia')
    Left = 72
    Top = 234
    ParamData = <
      item
        Name = 'PMNF_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'PMNF_PRODUTO'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'DATA_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'DATA_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryLISTA_MOV_PRODUTOSPMNF_TIPO: TStringField
      FieldName = 'PMNF_TIPO'
      Origin = 'PMNF_TIPO'
      Size = 3
    end
    object fdqryLISTA_MOV_PRODUTOSPMNF_SEQUENCIA: TIntegerField
      FieldName = 'PMNF_SEQUENCIA'
      Origin = 'PMNF_SEQUENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_MOV_PRODUTOSPMNF_DT_MOVIMENTO: TDateField
      FieldName = 'PMNF_DT_MOVIMENTO'
      Origin = 'PMNF_DT_MOVIMENTO'
    end
    object fdqryLISTA_MOV_PRODUTOSPMNF_QUANTIDADE: TBCDField
      FieldName = 'PMNF_QUANTIDADE'
      Origin = 'PMNF_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_MOV_PRODUTOSPMNF_ORIGEM_NUMERO: TIntegerField
      FieldName = 'PMNF_ORIGEM_NUMERO'
      Origin = 'PMNF_ORIGEM_NUMERO'
    end
    object fdqryLISTA_MOV_PRODUTOSPMNF_ORIGEM_MOVIMENTO: TStringField
      FieldName = 'PMNF_ORIGEM_MOVIMENTO'
      Origin = 'PMNF_ORIGEM_MOVIMENTO'
      Size = 30
    end
    object fdqryLISTA_MOV_PRODUTOSCFOP: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CFOP'
      Origin = 'CFOP'
      ProviderFlags = []
      ReadOnly = True
      Size = 4
    end
    object fdqryLISTA_MOV_PRODUTOSVALOR_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_TOTAL'
      Origin = 'VALOR_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryLISTA_MOV_PRODUTOSVALOR_IPI: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'VALOR_IPI'
      Origin = 'VALOR_IPI'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_MOV_PRODUTOSSERIE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'SERIE'
      Origin = 'SERIE'
      ProviderFlags = []
      ReadOnly = True
      Size = 11
    end
    object fdqryLISTA_MOV_PRODUTOSNUMERO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'NUMERO'
      Origin = 'NUMERO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PRODUTOSCOD: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'COD'
      Origin = 'COD'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryLISTA_MOV_PRODUTOSPRD_TIPO_PRODUTO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Produto'
      FieldName = 'PRD_TIPO_PRODUTO'
      Origin = 'PRD_TIPO_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
    object fdqryLISTA_MOV_PRODUTOSSTATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'STATUS'
      Origin = 'STATUS'
      ProviderFlags = []
      ReadOnly = True
      Size = 1
    end
  end
  object frxrprtRCPE: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43945.401883587960000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var'
      '  vTransportar: string;'
      
        '  vTotalEntrada, vTotalSaida: Currency;                         ' +
        '                                                     '
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if <RCPE_MOVIMENTOS."RCPEM_SAIDA_ENT"> = '#39'E'#39' then'
      
        '    vTotalEntrada := vTotalEntrada + <RCPE_MOVIMENTOS."RCPEM_QTD' +
        'E">;'
      '      '
      '  if <RCPE_MOVIMENTOS."RCPEM_SAIDA_ENT"> = '#39'S'#39' then'
      '    vTotalSaida := vTotalSaida + <RCPE_MOVIMENTOS."RCPEM_QTDE">;'
      ''
      '{  if <RCPE_MOVIMENTOS."RCPEM_SAIDA_ENT"> = '#39'I'#39' then'
      '  begin              '
      '    MasterData1.Visible := False;'
      
        '    GroupFooter1.Visible := False;                              ' +
        '                '
      '  end            '
      '  else'
      '  begin              '
      '    MasterData1.Visible := True;'
      '    GroupFooter1.Visible := True;        '
      '  end}              '
      'end;'
      ''
      'procedure GroupHeader1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  vTotalEntrada := 0;  '
      '  vTotalSaida := 0;  '
      'end;'
      '  '
      'procedure GroupFooter1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  mmVlrEntrada.Text := FormatFloat('#39'##,##0.000'#39', vTotalEntrada);'
      
        '  mmVlrSaida.Text := FormatFloat('#39'##,##0.000'#39', vTotalSaida);    ' +
        '     '
      'end;'
      ''
      'begin'
      ''
      '  vTransportar := '#39'0,00'#39';'
      '  vTotalEntrada := 0;'
      '  vTotalSaida := 0;                                           '
      ''
      'end.')
    Left = 856
    Top = 234
    Datasets = <
      item
        DataSet = frxdbdtstLISTA_RCPE_MOVIMENTOS
        DataSetName = 'RCPE_MOVIMENTOS'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vIE'
        Value = Null
      end
      item
        Name = 'vCNPJ'
        Value = Null
      end
      item
        Name = 'vFolha'
        Value = Null
      end
      item
        Name = 'vLivro'
        Value = Null
      end
      item
        Name = 'vData'
        Value = Null
      end
      item
        Name = 'vPeriodo'
        Value = Null
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelLivroRCPEP3: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      ResetPageNumbers = True
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 17.007874020000000000
        Top = 296.000000000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbdtstLISTA_RCPE_MOVIMENTOS
        DataSetName = 'RCPE_MOVIMENTOS'
        RowCount = 0
        object Memo64: TfrxMemoView
          Left = 564.000000000000000000
          Width = 86.929141180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_ESTOQUE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo65: TfrxMemoView
          Left = 412.000000000000000000
          Width = 75.590551180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_VALOR"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo66: TfrxMemoView
          Left = 115.000000000000000000
          Width = 67.385900000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_DATA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo67: TfrxMemoView
          Width = 30.614173230000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_ESP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo68: TfrxMemoView
          Left = 31.000000000000000000
          Width = 37.149660000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_SERIE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo69: TfrxMemoView
          Left = 68.000000000000000000
          Width = 47.252010000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_NUMERO"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo70: TfrxMemoView
          Left = 182.000000000000000000
          Width = 25.811070000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = 'dd'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_DATA"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo71: TfrxMemoView
          Left = 208.000000000000000000
          Width = 34.015750470000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo72: TfrxMemoView
          Left = 242.000000000000000000
          Width = 34.015748030000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_CFOP"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo73: TfrxMemoView
          Left = 276.000000000000000000
          Width = 29.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_SAIDA_ENT"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo74: TfrxMemoView
          Left = 306.000000000000000000
          Width = 29.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_COD"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo75: TfrxMemoView
          Left = 336.000000000000000000
          Width = 75.590551180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_QTDE"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo76: TfrxMemoView
          Left = 650.417322830000000000
          Width = 105.488188980000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_OBS"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo77: TfrxMemoView
          Left = 488.000000000000000000
          Width = 75.590551180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEM_VALOR_IPI"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 18.110236220000000000
        Top = 256.000000000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupHeader1OnBeforePrint'
        Condition = 'RCPE_MOVIMENTOS."RCPEM_PRODUTO"'
        ResetPageNumbers = True
        StartNewPage = True
        object mmTransporte: TfrxMemoView
          Left = 564.000000000000000000
          Top = 0.102350000000000000
          Width = 86.929141180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."RCPEP_ESTOQUE_ANT"]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo42: TfrxMemoView
          Left = 412.409448820000000000
          Top = 0.102350000000001000
          Width = 151.181102360000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'SALDO ANTERIOR =>')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo13: TfrxMemoView
          Left = 115.000000000000000000
          Top = 0.102350000000001000
          Width = 67.385900000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = 'dd.mm.yyyy'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '[vData]')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo54: TfrxMemoView
          Top = 0.102350000000001000
          Width = 30.614173230000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWhite
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo55: TfrxMemoView
          Left = 31.000000000000000000
          Top = 0.102350000000001000
          Width = 37.149660000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo56: TfrxMemoView
          Left = 68.000000000000000000
          Top = 0.102350000000001000
          Width = 47.252010000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo57: TfrxMemoView
          Left = 182.000000000000000000
          Top = 0.102350000000001000
          Width = 25.811070000000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = 'dd'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo58: TfrxMemoView
          Left = 208.000000000000000000
          Top = 0.102350000000001000
          Width = 34.015750470000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo59: TfrxMemoView
          Left = 242.000000000000000000
          Top = 0.102350000000001000
          Width = 34.015748030000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo60: TfrxMemoView
          Left = 276.000000000000000000
          Top = 0.102350000000001000
          Width = 29.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo61: TfrxMemoView
          Left = 306.000000000000000000
          Top = 0.102350000000001000
          Width = 29.590600000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo62: TfrxMemoView
          Left = 336.000000000000000000
          Top = 0.102350000000001000
          Width = 75.590551180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo63: TfrxMemoView
          Left = 650.417322830000000000
          Top = 0.102350000000001000
          Width = 105.488188980000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 41.574830000000000000
        Top = 332.000000000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'GroupFooter1OnBeforePrint'
        object Memo37: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 41.574830000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          HAlign = haCenter
          ParentFont = False
          VAlign = vaCenter
        end
        object mmVlrEntrada: TfrxMemoView
          Left = 283.086580000000000000
          Top = 2.755905509999990000
          Width = 128.503971180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
          Wysiwyg = False
        end
        object Memo46: TfrxMemoView
          Left = 45.629870000000000000
          Top = 2.755905509999990000
          Width = 236.960730000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'SUBTOTAL ENTRADAS =>')
          ParentFont = False
        end
        object mmVlrSaida: TfrxMemoView
          Left = 283.086580000000000000
          Top = 22.558750000000000000
          Width = 128.503971180000000000
          Height = 17.007874020000000000
          DisplayFormat.FormatStr = '%2.4n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
          Wysiwyg = False
        end
        object Memo27: TfrxMemoView
          Left = 45.629870000000000000
          Top = 22.558750000000000000
          Width = 236.960730000000000000
          Height = 17.007874020000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'SUBTOTAL SAIDAS =>')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 392.000000000000000000
        Width = 755.906000000000000000
        object Page: TfrxMemoView
          Left = 489.827150000000000000
          Top = 6.000000000000000000
          Width = 262.960730000000000000
          Height = 15.118120000000000000
          Visible = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina: [Page]')
          ParentFont = False
          WordWrap = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 220.495980000000000000
        Top = 16.000000000000000000
        Width = 755.906000000000000000
        OnBeforePrint = 'PageHeader1OnBeforePrint'
        object Memo14: TfrxMemoView
          Align = baClient
          Width = 755.906000000000000000
          Height = 220.495980000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftLeft, ftRight, ftTop, ftBottom]
          ParentFont = False
          WordWrap = False
        end
        object Memo1: TfrxMemoView
          Top = 3.307050000000000000
          Width = 755.905511810000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            
              'LIVRO REGISTRO CONTROLE DE PRODUCAOO E ESTOQUE - RCPE - MODELO P' +
              '3')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Left = 1.000000000000000000
          Top = 52.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'RAZAO SOCIAL..: ')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          Left = 103.000000000000000000
          Top = 52.307050000000000000
          Width = 274.731910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."EMP_RAZAO_SOCIAL"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo4: TfrxMemoView
          Left = 1.000000000000000000
          Top = 71.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'INSCR.ESTADUAL:')
          ParentFont = False
          WordWrap = False
        end
        object Memo5: TfrxMemoView
          Left = 379.748610000000000000
          Top = 52.307050000000000000
          Width = 75.590573150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'C.N.P.J...:')
          ParentFont = False
          WordWrap = False
        end
        object Memo6: TfrxMemoView
          Left = 103.000000000000000000
          Top = 71.307050000000000000
          Width = 153.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."EMP_IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          Left = 455.000000000000000000
          Top = 52.307050000000000000
          Width = 128.503915040000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."EMP_CNPJ"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo8: TfrxMemoView
          Left = 1.000000000000000000
          Top = 90.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'FOLHA.........:')
          ParentFont = False
          WordWrap = False
        end
        object Memo12: TfrxMemoView
          Left = 1.000000000000000000
          Top = 109.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'PRODUTO.......:')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          Top = 163.236240000000000000
          Width = 30.614173230000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'ESP')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo19: TfrxMemoView
          Left = 564.000000000000000000
          Top = 131.236240000000000000
          Width = 86.929141180000000000
          Height = 88.818897640000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'ESTOQUE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo16: TfrxMemoView
          Left = 650.417322830000000000
          Top = 131.236240000000000000
          Width = 105.488188980000000000
          Height = 88.818897640000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Memo.UTF8W = (
            'OBSERVACAO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo15: TfrxMemoView
          Left = 276.000000000000000000
          Top = 131.031540000000000000
          Width = 288.377952755906000000
          Height = 32.125984250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'E N T R A D A / S A I D A S')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo45: TfrxMemoView
          Top = 29.307050000000000000
          Width = 822.047620000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8W = (
            'REGISTRO DE CONTROLE DE PRODU'#199#195'O E ESTOQUE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo28: TfrxMemoView
          Left = 583.937540000000000000
          Top = 29.307050000000000000
          Width = 222.992270000000000000
          Height = 102.047310000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftLeft]
          ParentFont = False
          WordWrap = False
        end
        object Memo30: TfrxMemoView
          Left = 588.000000000000000000
          Top = 67.307050000000000000
          Width = 166.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '1 - PROPRIO ESTABELECIMENTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo31: TfrxMemoView
          Left = 588.000000000000000000
          Top = 86.307050000000000000
          Width = 166.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '2 - OUTRO ESTABELECIMENTO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 588.000000000000000000
          Top = 105.307050000000000000
          Width = 166.590600000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -9
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '3 - DIVERSOS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo29: TfrxMemoView
          Left = 583.937540000000000000
          Top = 29.307050000000000000
          Width = 171.968503940000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'CODIGOS ENTRADAS E SAIDAS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo33: TfrxMemoView
          Left = 379.748610000000000000
          Top = 71.307050000000000000
          Width = 75.590573150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'MES/ANO...:')
          ParentFont = False
          WordWrap = False
        end
        object Memo34: TfrxMemoView
          Left = 379.748610000000000000
          Top = 90.307050000000000000
          Width = 75.590573150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'UNIDADE...:')
          ParentFont = False
          WordWrap = False
        end
        object Memo36: TfrxMemoView
          Left = 379.748610000000000000
          Top = 109.307050000000000000
          Width = 75.590573150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'CLAS.FISC.:')
          ParentFont = False
          WordWrap = False
        end
        object Memo39: TfrxMemoView
          Left = 455.000000000000000000
          Top = 90.307050000000000000
          Width = 128.503915040000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."PRD_UN_VENDA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo47: TfrxMemoView
          Left = 455.000000000000000000
          Top = 109.307050000000000000
          Width = 128.503915040000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[RCPE_MOVIMENTOS."PRD_NCM"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo10: TfrxMemoView
          Left = 103.000000000000000000
          Top = 109.307050000000000000
          Width = 274.731910000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            
              '[<RCPE_MOVIMENTOS."RCPEM_PRODUTO">] - [<RCPE_MOVIMENTOS."PRD_DES' +
              'CRICAO">]')
          ParentFont = False
          WordWrap = False
        end
        object Memo11: TfrxMemoView
          Left = 1.000000000000000000
          Top = 131.031540000000000000
          Width = 181.417440000000000000
          Height = 32.125984250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'D O C U M E N T O')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo48: TfrxMemoView
          Left = 181.000000000000000000
          Top = 131.031540000000000000
          Width = 95.488188980000000000
          Height = 32.125984250000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftTop, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'LANCAMENTOS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo20: TfrxMemoView
          Left = 31.000000000000000000
          Top = 163.236240000000000000
          Width = 37.149660000000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'SERIE'
            'SUB'
            'SERIE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 68.000000000000000000
          Top = 163.236240000000000000
          Width = 47.252010000000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'NUMERO')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo22: TfrxMemoView
          Left = 115.000000000000000000
          Top = 163.236240000000000000
          Width = 67.385900000000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'DATA')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo18: TfrxMemoView
          Left = 182.000000000000000000
          Top = 163.307050000000000000
          Width = 25.811070000000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'DIA')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo23: TfrxMemoView
          Left = 208.000000000000000000
          Top = 163.307050000000000000
          Width = 68.031540000000000000
          Height = 28.346456690000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight, ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            'CODIFIC')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo24: TfrxMemoView
          Left = 208.000000000000000000
          Top = 191.307050000000000000
          Width = 34.015750470000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'CTB')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 242.000000000000000000
          Top = 191.307050000000000000
          Width = 34.015748030000000000
          Height = 29.188930000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'FIS')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo49: TfrxMemoView
          Left = 276.000000000000000000
          Top = 163.307050000000000000
          Width = 29.590600000000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'RE '
            '/'
            'RS ')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo50: TfrxMemoView
          Left = 306.000000000000000000
          Top = 163.307050000000000000
          Width = 29.590600000000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'COD'
            '(*)')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo51: TfrxMemoView
          Left = 336.000000000000000000
          Top = 163.307050000000000000
          Width = 75.590551180000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'QUANTIDADE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo52: TfrxMemoView
          Left = 412.000000000000000000
          Top = 163.307050000000000000
          Width = 75.590551180000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'V A L O R')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo53: TfrxMemoView
          Left = 489.000000000000000000
          Top = 163.307050000000000000
          Width = 75.590551180000000000
          Height = 56.692913390000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftRight]
          HAlign = haCenter
          Memo.UTF8W = (
            'VALOR IPI')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 103.000000000000000000
          Top = 90.307050000000000000
          Width = 153.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[<Page#> + <vFolha>]')
          ParentFont = False
        end
        object vNomeEmpresa: TfrxMemoView
          Left = 455.000000000000000000
          Top = 71.307050000000000000
          Width = 128.503915040000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[vPeriodo]')
          ParentFont = False
        end
      end
    end
  end
  object frxdbdtstLISTA_RCPE_MOVIMENTOS: TfrxDBDataset
    UserName = 'RCPE_MOVIMENTOS'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RCPEM_EMPRESA=RCPEM_EMPRESA'
      'RCPEM_RCPE=RCPEM_RCPE'
      'RCPEM_PRODUTO=RCPEM_PRODUTO'
      'EMP_RAZAO_SOCIAL=EMP_RAZAO_SOCIAL'
      'EMP_CNPJ=EMP_CNPJ'
      'EMP_IE=EMP_IE'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_UN_VENDA=PRD_UN_VENDA'
      'PRD_NCM=PRD_NCM'
      'RCPEM_SEQ=RCPEM_SEQ'
      'RCPEM_ESP=RCPEM_ESP'
      'RCPEM_SERIE=RCPEM_SERIE'
      'RCPEM_NUMERO=RCPEM_NUMERO'
      'RCPEM_DATA=RCPEM_DATA'
      'RCPEM_CFOP=RCPEM_CFOP'
      'RCPEM_SAIDA_ENT=RCPEM_SAIDA_ENT'
      'RCPEM_COD=RCPEM_COD'
      'RCPEM_QTDE=RCPEM_QTDE'
      'RCPEM_VALOR=RCPEM_VALOR'
      'RCPEM_VALOR_IPI=RCPEM_VALOR_IPI'
      'RCPEM_ESTOQUE=RCPEM_ESTOQUE'
      'RCPEM_VALOR_UN=RCPEM_VALOR_UN'
      'RCPEM_OBS=RCPEM_OBS'
      'RCPE_DT_INICIAL=RCPE_DT_INICIAL'
      'RCPEP_ESTOQUE_ANT=RCPEP_ESTOQUE_ANT'
      'RCPE_DT_FINAL=RCPE_DT_FINAL')
    DataSet = fdqryREL_RCPE_MOVIMENTOS
    BCDToCurrency = False
    Left = 856
    Top = 185
  end
  object frxREL_A_F_RCPE: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 41976.595750300900000000
    ReportOptions.LastChange = 43332.595524768520000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      
        'procedure RelAberturaFechamentoRCPEOnBeforePrint(Sender: TfrxCom' +
        'ponent);'
      'begin'
      '      '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 680
    Top = 185
    Datasets = <
      item
        DataSet = frxdbdtstPedidoCapa
        DataSetName = 'frxDBDatasetAberturaFechamento'
      end>
    Variables = <
      item
        Name = ' Variav'#233'is Externas'
        Value = Null
      end
      item
        Name = 'vAbertura'
        Value = ''
      end
      item
        Name = 'vFechamento'
        Value = ''
      end>
    Style = <
      item
        Name = 'Title'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = clBlack
      end
      item
        Name = 'Group header'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Fill.BackColor = 52479
      end
      item
        Name = 'Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
      end
      item
        Name = 'Group footer'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
      end
      item
        Name = 'Header line'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = []
        Frame.Width = 2.000000000000000000
      end>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelAberturaFechamentoRCPE: TfrxReportPage
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -13
      Font.Name = 'Arial'
      Font.Style = [fsBold]
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 5.000000000000000000
      RightMargin = 5.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      ResetPageNumbers = True
      OnBeforePrint = 'RelAberturaFechamentoRCPEOnBeforePrint'
      object pageAbertura: TfrxPageHeader
        FillType = ftBrush
        Height = 1027.795300000000000000
        Top = 18.897650000000000000
        Width = 755.906000000000000000
        object Memo1: TfrxMemoView
          Top = 1.307050000000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            
              'LIVRO REGISTRO CONTROLE DE PRODUCAOO E ESTOQUE - RCPE - MODELO P' +
              '3')
          ParentFont = False
          WordWrap = False
        end
        object Memo2: TfrxMemoView
          Top = 51.307050000000010000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'RAZAO SOCIAL..: ')
          ParentFont = False
          WordWrap = False
        end
        object Memo3: TfrxMemoView
          Left = 102.000000000000000000
          Top = 51.307050000000010000
          Width = 654.290970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_EMPRESA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo4: TfrxMemoView
          Top = 70.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'INSCR.ESTADUAL:')
          ParentFont = False
          WordWrap = False
        end
        object Memo5: TfrxMemoView
          Left = 383.748610000000000000
          Top = 70.307050000000000000
          Width = 75.590573150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'C.N.P.J...:')
          ParentFont = False
          WordWrap = False
        end
        object Memo6: TfrxMemoView
          Left = 102.000000000000000000
          Top = 70.307050000000000000
          Width = 153.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo7: TfrxMemoView
          Left = 459.000000000000000000
          Top = 70.307050000000000000
          Width = 124.724385040000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_CNPJ"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo8: TfrxMemoView
          Top = 89.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'FOLHA.........:')
          ParentFont = False
          WordWrap = False
        end
        object Memo45: TfrxMemoView
          Top = 28.307050000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8W = (
            'REGISTRO DE CONTROLE DE PRODU'#199#195'O E ESTOQUE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo9: TfrxMemoView
          Left = 102.000000000000000000
          Top = 89.307050000000000000
          Width = 654.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_FOLHA_INICIAL"]')
          ParentFont = False
        end
        object Memo10: TfrxMemoView
          Align = baWidth
          Top = 184.102350000000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -24
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'TERMO DE ABERTURA')
          ParentFont = False
        end
        object Memo11: TfrxMemoView
          Align = baWidth
          Top = 291.102350000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            
              'REGISTRO DE CONTROLE DE PRODU'#199#195'O E ESTOQUE N'#218'MERO [frxDBDatasetA' +
              'berturaFechamento."RCPE_LIVRO"]')
          ParentFont = False
        end
        object mmDescricao: TfrxMemoView
          Left = 38.000000000000000000
          Top = 379.102350000000000000
          Width = 679.488250000000000000
          Height = 89.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              'CONT'#201'M ESTE LIVRO [frxDBDatasetAberturaFechamento."RCPE_FOLHA_FI' +
              'NAL"]([frxDBDatasetAberturaFechamento."RCPE_FOLHA_EXTENSO"]) FOL' +
              'HAS NUMERADAS AUTOMATICAMENTE POR PROCESSAMENTO DE DADOS DO N'#218'ME' +
              'RO [frxDBDatasetAberturaFechamento."RCPE_FOLHA_INICIAL"] AO N'#218'ME' +
              'RO [frxDBDatasetAberturaFechamento."RCPE_FOLHA_FINAL"] QUE SERVI' +
              'R'#193' PARA O LAN'#199'AMENTO DAS OPERA'#199#213'ES PR'#211'PRIAS DO ESTABELECIMENTO D' +
              'O CONTRIBUINTE ABAIXO IDENTIFICADO:')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo13: TfrxMemoView
          Left = 38.000000000000000000
          Top = 514.102350000000000000
          Width = 679.488250000000000000
          Height = 147.401670000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'RAZ'#195'O SOCIAL.: [frxDBDatasetAberturaFechamento."RCPE_EMPRESA"]'
            'ENDERE'#199'O.....: [frxDBDatasetAberturaFechamento."RCPE_ENDERECO"]'
            'BAIRRO.......: [frxDBDatasetAberturaFechamento."RCPE_BAIRRO"]'
            'CIDADE.......: [frxDBDatasetAberturaFechamento."RCPE_CIDADE"]'
            'ESTADO.......: [frxDBDatasetAberturaFechamento."RCPE_ESTADO"]'
            'C.N.P.J......: [frxDBDatasetAberturaFechamento."RCPE_CNPJ"]'
            'INSC.ESTADUAL: [frxDBDatasetAberturaFechamento."RCPE_IE"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo20: TfrxMemoView
          Top = 718.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_DATA_ABERTURA"]')
          ParentFont = False
        end
        object Memo22: TfrxMemoView
          Left = 39.000000000000000000
          Top = 855.102350000000000000
          Width = 319.866110000000000000
          Height = 65.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '______________________________________'
            '[frxDBDatasetAberturaFechamento."RCPE_PROPRIETARIO"]'
            '[frxDBDatasetAberturaFechamento."RCPE_CPF_PROPRIETARIO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo21: TfrxMemoView
          Left = 397.000000000000000000
          Top = 855.102350000000000000
          Width = 319.866110000000000000
          Height = 65.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '______________________________________'
            '[frxDBDatasetAberturaFechamento."RCPE_CONTADOR"]'
            '[frxDBDatasetAberturaFechamento."RCPE_CPF_CONTADOR"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
    object RelFechamentoRCPE: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      object pageFechamento: TfrxPageHeader
        FillType = ftBrush
        Height = 1027.795300000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo12: TfrxMemoView
          Top = 1.307050000000000000
          Width = 755.906000000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -19
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            
              'LIVRO REGISTRO CONTROLE DE PRODUCAOO E ESTOQUE - RCPE - MODELO P' +
              '3')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Top = 51.307050000000010000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'RAZAO SOCIAL..: ')
          ParentFont = False
          WordWrap = False
        end
        object Memo15: TfrxMemoView
          Left = 102.000000000000000000
          Top = 51.307050000000010000
          Width = 654.290970000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_EMPRESA"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo16: TfrxMemoView
          Top = 70.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'INSCR.ESTADUAL:')
          ParentFont = False
          WordWrap = False
        end
        object Memo17: TfrxMemoView
          Left = 383.748610000000000000
          Top = 70.307050000000000000
          Width = 75.590573150000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            'C.N.P.J...:')
          ParentFont = False
          WordWrap = False
        end
        object Memo18: TfrxMemoView
          Left = 102.000000000000000000
          Top = 70.307050000000000000
          Width = 153.094620000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_IE"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo19: TfrxMemoView
          Left = 459.000000000000000000
          Top = 70.307050000000000000
          Width = 124.724385040000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_CNPJ"]')
          ParentFont = False
          WordWrap = False
        end
        object Memo23: TfrxMemoView
          Top = 89.307050000000000000
          Width = 102.047244090000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'FOLHA.........:')
          ParentFont = False
          WordWrap = False
        end
        object Memo24: TfrxMemoView
          Top = 28.307050000000000000
          Width = 755.906000000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = [fsBold, fsItalic]
          Memo.UTF8W = (
            'REGISTRO DE CONTROLE DE PRODU'#199#195'O E ESTOQUE')
          ParentFont = False
          WordWrap = False
          VAlign = vaCenter
        end
        object Memo25: TfrxMemoView
          Left = 102.000000000000000000
          Top = 89.307050000000000000
          Width = 654.488250000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Courier New'
          Font.Style = []
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_FOLHA_FINAL"]')
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Align = baWidth
          Top = 184.102350000000000000
          Width = 718.110700000000000000
          Height = 26.456710000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -24
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'TERMO DE ENCERRAMENTO')
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Align = baWidth
          Top = 291.102350000000000000
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Courier New'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            
              'REGISTRO DE CONTROLE DE PRODU'#199#195'O E ESTOQUE N'#218'MERO [frxDBDatasetA' +
              'berturaFechamento."RCPE_LIVRO"]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 38.000000000000000000
          Top = 379.102350000000000000
          Width = 679.488250000000000000
          Height = 89.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            
              'CONT'#201'M ESTE LIVRO [frxDBDatasetAberturaFechamento."RCPE_FOLHA_FI' +
              'NAL"]([frxDBDatasetAberturaFechamento."RCPE_FOLHA_EXTENSO"]) FOL' +
              'HAS NUMERADAS AUTOMATICAMENTE POR PROCESSAMENTO DE DADOS DO N'#218'ME' +
              'RO [frxDBDatasetAberturaFechamento."RCPE_FOLHA_INICIAL"] AO N'#218'ME' +
              'RO [frxDBDatasetAberturaFechamento."RCPE_FOLHA_FINAL"] QUE SERVI' +
              'R'#193' PARA O LAN'#199'AMENTO DAS OPERA'#199#213'ES PR'#211'PRIAS DO ESTABELECIMENTO D' +
              'O CONTRIBUINTE ABAIXO IDENTIFICADO:')
          ParentFont = False
          Formats = <
            item
            end
            item
            end
            item
            end
            item
            end>
        end
        object Memo29: TfrxMemoView
          Left = 38.000000000000000000
          Top = 514.102350000000000000
          Width = 679.488250000000000000
          Height = 147.401670000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haBlock
          Memo.UTF8W = (
            'RAZ'#195'O SOCIAL.: [frxDBDatasetAberturaFechamento."RCPE_EMPRESA"]'
            'ENDERE'#199'O.....: [frxDBDatasetAberturaFechamento."RCPE_ENDERECO"]'
            'BAIRRO.......: [frxDBDatasetAberturaFechamento."RCPE_BAIRRO"]'
            'CIDADE.......: [frxDBDatasetAberturaFechamento."RCPE_CIDADE"]'
            'ESTADO.......: [frxDBDatasetAberturaFechamento."RCPE_ESTADO"]'
            'C.N.P.J......: [frxDBDatasetAberturaFechamento."RCPE_CNPJ"]'
            'INSC.ESTADUAL: [frxDBDatasetAberturaFechamento."RCPE_IE"]')
          ParentFont = False
          VAlign = vaCenter
          Formats = <
            item
            end
            item
            end>
        end
        object Memo30: TfrxMemoView
          Top = 718.102350000000000000
          Width = 755.906000000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[frxDBDatasetAberturaFechamento."RCPE_DATA_FECHAMENTO"]')
          ParentFont = False
        end
        object Memo31: TfrxMemoView
          Left = 39.000000000000000000
          Top = 855.102350000000000000
          Width = 319.866110000000000000
          Height = 65.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '______________________________________'
            '[frxDBDatasetAberturaFechamento."RCPE_PROPRIETARIO"]'
            '[frxDBDatasetAberturaFechamento."RCPE_CPF_PROPRIETARIO"]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo32: TfrxMemoView
          Left = 397.000000000000000000
          Top = 855.102350000000000000
          Width = 319.866110000000000000
          Height = 65.559060000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '______________________________________'
            '[frxDBDatasetAberturaFechamento."RCPE_CONTADOR"]'
            '[frxDBDatasetAberturaFechamento."RCPE_CPF_CONTADOR"]')
          ParentFont = False
          VAlign = vaCenter
        end
      end
    end
  end
  object fdmAberturaFechamento: TFDMemTable
    FieldDefs = <>
    IndexDefs = <>
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    StoreDefs = True
    Left = 680
    Top = 88
    object fdqryAberturaFechamentoRCPE_EMPRESA: TStringField
      FieldName = 'RCPE_EMPRESA'
      Size = 255
    end
    object fdqryAberturaFechamentoRCPE_IE: TStringField
      FieldName = 'RCPE_IE'
    end
    object fdqryAberturaFechamentoRCPE_CNPJ: TStringField
      FieldName = 'RCPE_CNPJ'
    end
    object fdqryAberturaFechamentoRCPE_FOLHA_INICIAL: TStringField
      FieldName = 'RCPE_FOLHA_INICIAL'
      Size = 4
    end
    object fdqryAberturaFechamentoRCPE_FOLHA_FINAL: TStringField
      FieldName = 'RCPE_FOLHA_FINAL'
      Size = 4
    end
    object fdqryAberturaFechamentoRCPE_FOLHA_EXTENSO: TStringField
      FieldName = 'RCPE_FOLHA_EXTENSO'
      Size = 255
    end
    object fdqryAberturaFechamentoRCPE_LIVRO: TStringField
      FieldName = 'RCPE_LIVRO'
      Size = 4
    end
    object fdqryAberturaFechamentoRCPE_DATA_ABERTURA: TStringField
      FieldName = 'RCPE_DATA_ABERTURA'
      Size = 255
    end
    object fdqryAberturaFechamentoRCPE_PROPRIETARIO: TStringField
      FieldName = 'RCPE_PROPRIETARIO'
      Size = 255
    end
    object fdqryAberturaFechamentoRCPE_CPF_PROPRIETARIO: TStringField
      FieldName = 'RCPE_CPF_PROPRIETARIO'
    end
    object fdqryAberturaFechamentoRCPE_CONTADOR: TStringField
      FieldName = 'RCPE_CONTADOR'
      Size = 255
    end
    object fdqryAberturaFechamentoRCPE_CPF_CONTADOR: TStringField
      FieldName = 'RCPE_CPF_CONTADOR'
    end
    object fdqryAberturaFechamentoRCPE_ENDERECO: TStringField
      FieldName = 'RCPE_ENDERECO'
      Size = 255
    end
    object fdqryAberturaFechamentoRCPE_BAIRRO: TStringField
      FieldName = 'RCPE_BAIRRO'
      Size = 100
    end
    object fdqryAberturaFechamentoRCPE_CIDADE: TStringField
      FieldName = 'RCPE_CIDADE'
      Size = 100
    end
    object fdqryAberturaFechamentoRCPE_ESTADO: TStringField
      FieldName = 'RCPE_ESTADO'
      Size = 2
    end
    object fdqryAberturaFechamentoRCPE_DATA_FECHAMENTO: TStringField
      FieldName = 'RCPE_DATA_FECHAMENTO'
      Size = 255
    end
  end
  object frxdbdtstPedidoCapa: TfrxDBDataset
    UserName = 'frxDBDatasetAberturaFechamento'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RCPE_EMPRESA=RCPE_EMPRESA'
      'RCPE_IE=RCPE_IE'
      'RCPE_CNPJ=RCPE_CNPJ'
      'RCPE_FOLHA_INICIAL=RCPE_FOLHA_INICIAL'
      'RCPE_FOLHA_FINAL=RCPE_FOLHA_FINAL'
      'RCPE_FOLHA_EXTENSO=RCPE_FOLHA_EXTENSO'
      'RCPE_LIVRO=RCPE_LIVRO'
      'RCPE_DATA_ABERTURA=RCPE_DATA_ABERTURA'
      'RCPE_PROPRIETARIO=RCPE_PROPRIETARIO'
      'RCPE_CPF_PROPRIETARIO=RCPE_CPF_PROPRIETARIO'
      'RCPE_CONTADOR=RCPE_CONTADOR'
      'RCPE_CPF_CONTADOR=RCPE_CPF_CONTADOR'
      'RCPE_ENDERECO=RCPE_ENDERECO'
      'RCPE_BAIRRO=RCPE_BAIRRO'
      'RCPE_CIDADE=RCPE_CIDADE'
      'RCPE_ESTADO=RCPE_ESTADO'
      'RCPE_DATA_FECHAMENTO=RCPE_DATA_FECHAMENTO')
    DataSet = fdmAberturaFechamento
    BCDToCurrency = False
    Left = 680
    Top = 136
  end
  object fdqryREL_RCPE_MOVIMENTOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select '
      '    tb_rcpe_movimentos.rcpem_empresa,'
      '    tb_rcpe_movimentos.rcpem_rcpe,'
      '    tb_rcpe_movimentos.rcpem_produto,'
      '    tb_empresa.emp_razao_social,'
      '    tb_empresa.emp_cnpj,'
      '    tb_empresa.emp_ie,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_ncm,'
      '    tb_rcpe_movimentos.rcpem_seq,'
      '    tb_rcpe_movimentos.rcpem_esp,'
      '    tb_rcpe_movimentos.rcpem_serie,'
      '    tb_rcpe_movimentos.rcpem_numero,'
      '    tb_rcpe_movimentos.rcpem_data,'
      '    tb_rcpe_movimentos.rcpem_cfop,'
      '    tb_rcpe_movimentos.rcpem_saida_ent,'
      '    tb_rcpe_movimentos.rcpem_cod,'
      '    tb_rcpe_movimentos.rcpem_qtde,'
      '    tb_rcpe_movimentos.rcpem_valor,'
      '    tb_rcpe_movimentos.rcpem_valor_ipi,'
      '    tb_rcpe_movimentos.rcpem_estoque,'
      '    tb_rcpe_movimentos.rcpem_valor_un,'
      '    tb_rcpe_movimentos.rcpem_obs,'
      '    tb_rcpe.rcpe_dt_inicial,'
      '    tb_rcpe.rcpe_dt_final,'
      '    tb_rcpe_produto.rcpep_estoque_ant'
      'from tb_rcpe_movimentos'
      
        '   left outer join tb_empresa on (tb_rcpe_movimentos.rcpem_empre' +
        'sa = tb_empresa.emp_id)'
      
        '   left outer join tb_produto on (tb_rcpe_movimentos.rcpem_empre' +
        'sa = tb_produto.prd_empresa) and (tb_rcpe_movimentos.rcpem_produ' +
        'to = tb_produto.prd_id)'
      
        '   left outer join tb_rcpe on (tb_rcpe_movimentos.rcpem_empresa ' +
        '= tb_rcpe.rcpe_empresa) and (tb_rcpe_movimentos.rcpem_rcpe = tb_' +
        'rcpe.rcpe_id)'
      
        '   left outer join tb_rcpe_produto on (tb_rcpe_movimentos.rcpem_' +
        'empresa = tb_rcpe_produto.rcpep_empresa) and (tb_rcpe_movimentos' +
        '.rcpem_rcpe = tb_rcpe_produto.rcpep_rcpe) and (tb_rcpe_movimento' +
        's.rcpem_produto = tb_rcpe_produto.rcpep_produto)'
      'where '
      '   ('
      '      (tb_rcpe_movimentos.rcpem_empresa = :rcpem_empresa)'
      '   and '
      '      (tb_rcpe_movimentos.rcpem_rcpe = :rcpem_rcpe)'
      '   )'
      
        'order by tb_rcpe_movimentos.rcpem_produto, tb_rcpe_movimentos.rc' +
        'pem_data, tb_rcpe_movimentos.rcpem_saida_ent, tb_rcpe_movimentos' +
        '.rcpem_seq')
    Left = 856
    Top = 88
    ParamData = <
      item
        Name = 'RCPEM_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCPEM_RCPE'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_EMPRESA: TIntegerField
      FieldName = 'RCPEM_EMPRESA'
      Origin = 'RCPEM_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_RCPE: TIntegerField
      FieldName = 'RCPEM_RCPE'
      Origin = 'RCPEM_RCPE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_PRODUTO: TIntegerField
      FieldName = 'RCPEM_PRODUTO'
      Origin = 'RCPEM_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RCPE_MOVIMENTOSEMP_RAZAO_SOCIAL: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_RAZAO_SOCIAL'
      Origin = 'EMP_RAZAO_SOCIAL'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryREL_RCPE_MOVIMENTOSEMP_CNPJ: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_CNPJ'
      Origin = 'EMP_CNPJ'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryREL_RCPE_MOVIMENTOSEMP_IE: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EMP_IE'
      Origin = 'EMP_IE'
      ProviderFlags = []
      ReadOnly = True
      Size = 18
    end
    object fdqryREL_RCPE_MOVIMENTOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryREL_RCPE_MOVIMENTOSPRD_UN_VENDA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      ProviderFlags = []
      ReadOnly = True
      Size = 3
    end
    object fdqryREL_RCPE_MOVIMENTOSPRD_NCM: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_NCM'
      Origin = 'PRD_NCM'
      ProviderFlags = []
      ReadOnly = True
      Size = 8
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_SEQ: TIntegerField
      FieldName = 'RCPEM_SEQ'
      Origin = 'RCPEM_SEQ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_ESP: TStringField
      FieldName = 'RCPEM_ESP'
      Origin = 'RCPEM_ESP'
      Size = 3
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_SERIE: TStringField
      FieldName = 'RCPEM_SERIE'
      Origin = 'RCPEM_SERIE'
      Size = 3
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_NUMERO: TIntegerField
      FieldName = 'RCPEM_NUMERO'
      Origin = 'RCPEM_NUMERO'
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_DATA: TDateField
      FieldName = 'RCPEM_DATA'
      Origin = 'RCPEM_DATA'
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_CFOP: TStringField
      FieldName = 'RCPEM_CFOP'
      Origin = 'RCPEM_CFOP'
      Size = 4
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_SAIDA_ENT: TStringField
      FieldName = 'RCPEM_SAIDA_ENT'
      Origin = 'RCPEM_SAIDA_ENT'
      Size = 2
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_COD: TIntegerField
      FieldName = 'RCPEM_COD'
      Origin = 'RCPEM_COD'
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_QTDE: TBCDField
      FieldName = 'RCPEM_QTDE'
      Origin = 'RCPEM_QTDE'
      DisplayFormat = ',0.000'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_VALOR: TBCDField
      FieldName = 'RCPEM_VALOR'
      Origin = 'RCPEM_VALOR'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_VALOR_IPI: TBCDField
      FieldName = 'RCPEM_VALOR_IPI'
      Origin = 'RCPEM_VALOR_IPI'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_ESTOQUE: TBCDField
      FieldName = 'RCPEM_ESTOQUE'
      Origin = 'RCPEM_ESTOQUE'
      Precision = 18
      Size = 2
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_VALOR_UN: TBCDField
      FieldName = 'RCPEM_VALOR_UN'
      Origin = 'RCPEM_VALOR_UN'
      Precision = 18
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEM_OBS: TBlobField
      FieldName = 'RCPEM_OBS'
      Origin = 'RCPEM_OBS'
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPE_DT_INICIAL: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'RCPE_DT_INICIAL'
      Origin = 'RCPE_DT_INICIAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPEP_ESTOQUE_ANT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RCPEP_ESTOQUE_ANT'
      Origin = 'RCPEP_ESTOQUE_ANT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryREL_RCPE_MOVIMENTOSRCPE_DT_FINAL: TDateField
      AutoGenerateValue = arDefault
      FieldName = 'RCPE_DT_FINAL'
      Origin = 'RCPE_DT_FINAL'
      ProviderFlags = []
      ReadOnly = True
    end
  end
  object dsREL_RCPE_MOVIMENTOS: TDataSource
    DataSet = fdqryREL_RCPE_MOVIMENTOS
    Left = 856
    Top = 136
  end
  object fdqryRCPE_GRUPO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsRCPE
    SQL.Strings = (
      'select'
      '    tb_rcpe_produto.rcpep_produto,'
      '    tb_rcpe_produto.rcpep_un,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_grupo,'
      '    tb_prod_grupo.pgru_descricao,'
      '    sum(tb_rcpe_produto.rcpep_total_ent) as rcpep_total_ent,'
      '    sum(tb_rcpe_produto.rcpep_total_saida) as rcpep_total_saida,'
      '   (select first 1'
      '        tb_rcpe_estoque_inicial.rcpep_estoque_ant'
      '     from tb_rcpe_produto tb_rcpe_estoque_inicial'
      
        '        left outer join tb_rcpe tb_rcpe_inicial on (tb_rcpe_inic' +
        'ial.rcpe_empresa = tb_rcpe_estoque_inicial.rcpep_empresa) and (t' +
        'b_rcpe_inicial.rcpe_id = tb_rcpe_estoque_inicial.rcpep_rcpe)'
      '     where'
      '     ('
      '      (tb_rcpe_estoque_inicial.rcpep_empresa = :rcpep_empresa)'
      '      and (tb_rcpe_inicial.rcpe_dt_inicial >= :rcpe_dt_inicial)'
      '      and (tb_rcpe_inicial.rcpe_dt_final <= :rcpe_dt_final)'
      
        '      and (tb_rcpe_estoque_inicial.rcpep_produto = tb_rcpe_produ' +
        'to.rcpep_produto)'
      '      )'
      '      order by tb_rcpe_inicial.rcpe_dt_inicial'
      '    ) as rcpep_estoque_ant,'
      '   (select first 1'
      '        tb_rcpe_estoque_inicial.rcpep_estoque'
      '     from tb_rcpe_produto tb_rcpe_estoque_inicial'
      
        '        left outer join tb_rcpe tb_rcpe_inicial on (tb_rcpe_inic' +
        'ial.rcpe_empresa = tb_rcpe_estoque_inicial.rcpep_empresa) and (t' +
        'b_rcpe_inicial.rcpe_id = tb_rcpe_estoque_inicial.rcpep_rcpe)'
      '     where'
      '     ('
      '      (tb_rcpe_estoque_inicial.rcpep_empresa = :rcpep_empresa)'
      '      and (tb_rcpe_inicial.rcpe_dt_inicial >= :rcpe_dt_inicial)'
      '      and (tb_rcpe_inicial.rcpe_dt_final <= :rcpe_dt_final)'
      
        '      and (tb_rcpe_estoque_inicial.rcpep_produto = tb_rcpe_produ' +
        'to.rcpep_produto)'
      '      )'
      '      order by tb_rcpe_inicial.rcpe_dt_inicial desc'
      '    ) as rcpep_estoque_atual'
      'from tb_rcpe_produto'
      
        '   left outer join tb_rcpe on (tb_rcpe.rcpe_empresa = tb_rcpe_pr' +
        'oduto.rcpep_empresa) and (tb_rcpe.rcpe_id = tb_rcpe_produto.rcpe' +
        'p_rcpe)'
      
        '   left outer join tb_produto on (tb_rcpe_produto.rcpep_empresa ' +
        '= tb_produto.prd_empresa) and (tb_rcpe_produto.rcpep_produto = t' +
        'b_produto.prd_id)'
      
        '   left outer join tb_prod_grupo on (tb_produto.prd_grupo = tb_p' +
        'rod_grupo.pgru_id)'
      'where '
      '   ('
      '      (tb_rcpe_produto.rcpep_empresa = :rcpep_empresa)'
      '      and (tb_rcpe.rcpe_dt_inicial >= :rcpe_dt_inicial)'
      '      and (tb_rcpe.rcpe_dt_final <= :rcpe_dt_final)'
      '   )'
      ''
      'group by tb_rcpe_produto.rcpep_produto,'
      '         tb_rcpe_produto.rcpep_un,'
      '         tb_produto.prd_descricao,'
      '         tb_produto.prd_grupo,'
      '         tb_prod_grupo.pgru_descricao')
    Left = 688
    Top = 288
    ParamData = <
      item
        Name = 'RCPEP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'RCPE_DT_INICIAL'
        DataType = ftDate
        ParamType = ptInput
      end
      item
        Name = 'RCPE_DT_FINAL'
        DataType = ftDate
        ParamType = ptInput
      end>
    object fdqryRCPE_GRUPORCPEP_PRODUTO: TIntegerField
      FieldName = 'RCPEP_PRODUTO'
      Origin = 'RCPEP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryRCPE_GRUPORCPEP_UN: TStringField
      FieldName = 'RCPEP_UN'
      Origin = 'RCPEP_UN'
      Size = 3
    end
    object fdqryRCPE_GRUPOPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRCPE_GRUPOPRD_GRUPO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRD_GRUPO'
      Origin = 'PRD_GRUPO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryRCPE_GRUPOPGRU_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PGRU_DESCRICAO'
      Origin = 'PGRU_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryRCPE_GRUPORCPEP_TOTAL_ENT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RCPEP_TOTAL_ENT'
      Origin = 'RCPEP_TOTAL_ENT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRCPE_GRUPORCPEP_TOTAL_SAIDA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RCPEP_TOTAL_SAIDA'
      Origin = 'RCPEP_TOTAL_SAIDA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRCPE_GRUPORCPEP_ESTOQUE_ANT: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RCPEP_ESTOQUE_ANT'
      Origin = 'RCPEP_ESTOQUE_ANT'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
    object fdqryRCPE_GRUPORCPEP_ESTOQUE_ATUAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'RCPEP_ESTOQUE_ATUAL'
      Origin = 'RCPEP_ESTOQUE_ATUAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
      Size = 2
    end
  end
  object frxdbRCPE_GRUPO: TfrxDBDataset
    UserName = 'RCPE_GRUPO'
    CloseDataSource = False
    FieldAliases.Strings = (
      'RCPEP_PRODUTO=RCPEP_PRODUTO'
      'RCPEP_UN=RCPEP_UN'
      'PRD_DESCRICAO=PRD_DESCRICAO'
      'PRD_GRUPO=PRD_GRUPO'
      'PGRU_DESCRICAO=PGRU_DESCRICAO'
      'RCPEP_TOTAL_ENT=RCPEP_TOTAL_ENT'
      'RCPEP_TOTAL_SAIDA=RCPEP_TOTAL_SAIDA'
      'RCPEP_ESTOQUE_ANT=RCPEP_ESTOQUE_ANT'
      'RCPEP_ESTOQUE_ATUAL=RCPEP_ESTOQUE_ATUAL')
    DataSet = fdqryRCPE_GRUPO
    BCDToCurrency = False
    Left = 688
    Top = 339
  end
  object frxRCPE_GRUPO: TfrxReport
    Version = '5.3.16'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'CutePDF Writer'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 43381.625694085590000000
    ReportOptions.LastChange = 43391.434817037000000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      ''
      'procedure MasterData1OnBeforePrint(Sender: TfrxComponent);'
      'begin'
      ' if Frac(<Line> / 2) = 0.5 then'
      '   mmoLinha.Color := $00EBEBEB'
      '  else'
      '   mmoLinha.Color := clWhite;'
      ' '
      '     '
      'end;'
      ''
      'begin'
      ''
      'end.')
    Left = 688
    Top = 388
    Datasets = <
      item
        DataSet = frxdbRCPE_GRUPO
        DataSetName = 'RCPE_GRUPO'
      end>
    Variables = <
      item
        Name = ' New Category1'
        Value = Null
      end
      item
        Name = 'vNomeEmpresa'
        Value = Null
      end
      item
        Name = 'vTituloRelatorio'
        Value = Null
      end
      item
        Name = 'vDescFiltros'
        Value = Null
      end>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object RelRCPEPorGrupo: TfrxReportPage
      PaperWidth = 210.000000000000000000
      PaperHeight = 297.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      OnBeforePrint = 'RelRCPEPorGrupoOnBeforePrint'
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 347.716760000000000000
        Width = 718.110700000000000000
        object Memo4: TfrxMemoView
          Top = 1.000000000000000000
          Width = 680.315400000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[Date] [Time]')
          ParentFont = False
        end
        object Memo5: TfrxMemoView
          Align = baRight
          Left = 642.520100000000000000
          Top = 1.000000000000000000
          Width = 75.590600000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#]')
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Height = 102.047310000000000000
        Top = 18.897650000000000000
        Width = 718.110700000000000000
        object Memo1: TfrxMemoView
          Align = baBottom
          Left = -4.000000000000000000
          Top = 83.149660000000000000
          Width = 1046.929810000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object Memo12: TfrxMemoView
          Left = 1.559060000000000000
          Top = 3.779530000000001000
          Width = 468.661720000000000000
          Height = 30.236240000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -21
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vTituloRelatorio]')
          ParentFont = False
        end
        object Memo13: TfrxMemoView
          Left = 1.559060000000000000
          Top = 36.015770000000010000
          Width = 468.661720000000000000
          Height = 30.236230240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[vDescFiltros]')
          ParentFont = False
          WordWrap = False
        end
        object Memo14: TfrxMemoView
          Left = 1.559060000000000000
          Top = 66.031540000000010000
          Width = 60.472480000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Emiss'#227'o: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo15: TfrxMemoView
          Left = 153.519790000000000000
          Top = 66.031583940000000000
          Width = 37.795300000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            'Hora: ')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo16: TfrxMemoView
          Left = 61.590600000000000000
          Top = 66.031583940000000000
          Width = 79.370130000000000000
          Height = 15.118120000000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Date]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo18: TfrxMemoView
          Left = 473.244821890000000000
          Top = 3.779530000000001000
          Width = 241.889688110000000000
          Height = 59.118107800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[vNomeEmpresa]')
          ParentFont = False
          VAlign = vaCenter
        end
        object Memo17: TfrxMemoView
          Left = 191.315090000000000000
          Top = 66.031540000000010000
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          AutoWidth = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Microsoft Sans Serif'
          Font.Style = []
          Memo.UTF8W = (
            '[Time]')
          ParentFont = False
          VAlign = vaBottom
        end
        object Memo9: TfrxMemoView
          Left = -0.440940000000000000
          Top = 84.606370000000000000
          Width = 48.212598430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'C'#243'digo')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          Left = 50.000000000000000000
          Top = 84.606370000000000000
          Width = 332.330718430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Descri'#231#227'o do Produto')
          ParentFont = False
        end
        object Memo3: TfrxMemoView
          Left = 384.000000000000000000
          Top = 84.606370000000000000
          Width = 30.212598430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haCenter
          Memo.UTF8W = (
            'Unid')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          Left = 416.000000000000000000
          Top = 84.606370000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Ant.')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          Left = 492.000000000000000000
          Top = 84.606370000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Entradas')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          Left = 568.000000000000000000
          Top = 84.606370000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Sa'#237'das')
          ParentFont = False
        end
        object Memo19: TfrxMemoView
          Left = 644.339041570000000000
          Top = 84.606370000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Saldo Atual')
          ParentFont = False
        end
      end
      object GroupHeader1: TfrxGroupHeader
        FillType = ftBrush
        Height = 22.677180000000000000
        Top = 181.417440000000000000
        Width = 718.110700000000000000
        Condition = '<RCPE_GRUPO."PGRU_DESCRICAO">'
        object Memo31: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 22.677180000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop]
          ParentFont = False
        end
        object Memo27: TfrxMemoView
          Top = 1.889763780000010000
          Width = 715.291345910000000000
          Height = 18.897637800000000000
          Font.Charset = EASTEUROPE_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Memo.UTF8W = (
            'Grupo: [RCPE_GRUPO."PRD_GRUPO"] - [RCPE_GRUPO."PGRU_DESCRICAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
      end
      object GroupFooter1: TfrxGroupFooter
        FillType = ftBrush
        Height = 19.015757800000000000
        Top = 268.346630000000000000
        Width = 718.110700000000000000
        object Memo10: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 19.015757800000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          ParentFont = False
        end
        object Memo26: TfrxMemoView
          Left = 416.000000000000000000
          Top = 0.653369999999995400
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<RCPE_GRUPO."RCPEP_ESTOQUE_ANT">,MasterData1)]')
          ParentFont = False
        end
        object Memo28: TfrxMemoView
          Left = 492.000000000000000000
          Top = 0.653369999999995400
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<RCPE_GRUPO."RCPEP_TOTAL_ENT">,MasterData1)]')
          ParentFont = False
        end
        object Memo29: TfrxMemoView
          Left = 568.000000000000000000
          Top = 0.653369999999995400
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<RCPE_GRUPO."RCPEP_TOTAL_SAIDA">,MasterData1)]')
          ParentFont = False
        end
        object Memo30: TfrxMemoView
          Left = 644.339041570000000000
          Top = 0.653369999999995400
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.3n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[SUM(<RCPE_GRUPO."RCPEP_ESTOQUE_ATUAL">,MasterData1)]')
          ParentFont = False
        end
        object Memo32: TfrxMemoView
          Left = 319.724348430000000000
          Top = 0.653369999999995400
          Width = 94.488250000000000000
          Height = 15.118110240000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          HAlign = haRight
          Memo.UTF8W = (
            'Total do Grupo:')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Height = 18.897650000000000000
        Top = 226.771800000000000000
        Width = 718.110700000000000000
        OnBeforePrint = 'MasterData1OnBeforePrint'
        DataSet = frxdbRCPE_GRUPO
        DataSetName = 'RCPE_GRUPO'
        RowCount = 0
        object mmoLinha: TfrxMemoView
          Align = baClient
          Width = 718.110700000000000000
          Height = 18.897650000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = [ftTop, ftBottom]
          ParentFont = False
        end
        object frxDBDatasetRELATORIO_PEDIDOCLI_RSOCIAL_NOME: TfrxMemoView
          Left = -0.440940000000000000
          Top = 2.000000000000000000
          Width = 48.212598430000000000
          Height = 15.118110240000000000
          DataField = 'RCPEP_PRODUTO'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_GRUPO."RCPEP_PRODUTO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo20: TfrxMemoView
          Left = 50.000000000000000000
          Top = 2.000000000000000000
          Width = 332.330718430000000000
          Height = 15.118110240000000000
          DataField = 'PRD_DESCRICAO'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          Memo.UTF8W = (
            '[RCPE_GRUPO."PRD_DESCRICAO"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object Memo21: TfrxMemoView
          Left = 384.000000000000000000
          Top = 2.000000000000000000
          Width = 30.212598430000000000
          Height = 15.118110240000000000
          DataField = 'RCPEP_UN'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haCenter
          Memo.UTF8W = (
            '[RCPE_GRUPO."RCPEP_UN"]')
          ParentFont = False
          Formats = <
            item
            end
            item
            end>
        end
        object mmAnterior: TfrxMemoView
          Left = 416.000000000000000000
          Top = 1.000000000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataField = 'RCPEP_ESTOQUE_ANT'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_GRUPO."RCPEP_ESTOQUE_ANT"]')
          ParentFont = False
        end
        object Memo23: TfrxMemoView
          Left = 492.000000000000000000
          Top = 2.000000000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataField = 'RCPEP_TOTAL_ENT'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_GRUPO."RCPEP_TOTAL_ENT"]')
          ParentFont = False
        end
        object Memo24: TfrxMemoView
          Left = 568.000000000000000000
          Top = 2.000000000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataField = 'RCPEP_TOTAL_SAIDA'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_GRUPO."RCPEP_TOTAL_SAIDA"]')
          ParentFont = False
        end
        object Memo25: TfrxMemoView
          Left = 644.339041570000000000
          Top = 2.000000000000000000
          Width = 73.771658430000000000
          Height = 15.118110240000000000
          DataField = 'RCPEP_ESTOQUE_ATUAL'
          DataSet = frxdbRCPE_GRUPO
          DataSetName = 'RCPE_GRUPO'
          DisplayFormat.FormatStr = '%2.2n'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'Arial'
          Font.Style = []
          HAlign = haRight
          Memo.UTF8W = (
            '[RCPE_GRUPO."RCPEP_ESTOQUE_ATUAL"]')
          ParentFont = False
        end
      end
    end
  end
end
