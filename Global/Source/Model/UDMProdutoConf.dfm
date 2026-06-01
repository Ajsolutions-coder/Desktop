object DMProdutoConf: TDMProdutoConf
  Height = 600
  Width = 800
  PixelsPerInch = 120
  object fdqryTB_PRODUTO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select tb_produto_conf.*'
      'from'
      'tb_produto_conf'
      'where'
      'tb_produto_conf.pc_empresa = :pc_empresa')
    Left = 130
    Top = 90
    ParamData = <
      item
        Name = 'PC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PRODUTO_CONFPC_EMPRESA: TIntegerField
      FieldName = 'PC_EMPRESA'
      Origin = 'PC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_CONFPC_AUMENTO_TABLET: TBCDField
      DisplayLabel = 'Aumento Mobile'
      FieldName = 'PC_AUMENTO_TABLET'
      Origin = 'PC_AUMENTO_TABLET'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_ESTOQUE_DEPOSITO: TStringField
      DisplayLabel = 'Controlar Estoque Gerencial'
      FieldName = 'PC_ESTOQUE_DEPOSITO'
      Origin = 'PC_ESTOQUE_DEPOSITO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_ESTOQUE_LOJA: TStringField
      DisplayLabel = 'Controlar Estoque Fiscal'
      FieldName = 'PC_ESTOQUE_LOJA'
      Origin = 'PC_ESTOQUE_LOJA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_VALIDAR_DADOS_FISCAIS: TStringField
      DisplayLabel = 'Validar Estoque Fiscal'
      FieldName = 'PC_VALIDAR_DADOS_FISCAIS'
      Origin = 'PC_VALIDAR_DADOS_FISCAIS'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_PIS_CST_SAI: TStringField
      DisplayLabel = 'PIS/COFINS Cst Sa'#237'da'
      FieldName = 'PC_PIS_CST_SAI'
      Origin = 'PC_PIS_CST_SAI'
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_PIS_CST_ENT: TStringField
      DisplayLabel = 'PIS/COFINS Cst Entrada'
      FieldName = 'PC_PIS_CST_ENT'
      Origin = 'PC_PIS_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_PIS_ALIQ_SAI: TBCDField
      DisplayLabel = 'PIS Sa'#237'da (%)'
      FieldName = 'PC_PIS_ALIQ_SAI'
      Origin = 'PC_PIS_ALIQ_SAI'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CONFPC_PIS_ALIQ_ENT: TBCDField
      DisplayLabel = 'PIS Entrada (%)'
      FieldName = 'PC_PIS_ALIQ_ENT'
      Origin = 'PC_PIS_ALIQ_ENT'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CONFPC_COFINS_ALIQ_SAI: TBCDField
      DisplayLabel = 'COFINS Sa'#237'da (%)'
      FieldName = 'PC_COFINS_ALIQ_SAI'
      Origin = 'PC_COFINS_ALIQ_SAI'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CONFPC_COFINS_ALIQ_ENT: TBCDField
      DisplayLabel = 'COFINS Entrada (%)'
      FieldName = 'PC_COFINS_ALIQ_ENT'
      Origin = 'PC_COFINS_ALIQ_ENT'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CONFPC_IPI_CST: TStringField
      DisplayLabel = 'IPI Cst Sa'#237'da '
      FieldName = 'PC_IPI_CST'
      Origin = 'PC_IPI_CST'
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_IPI_CST_ENT: TStringField
      DisplayLabel = 'IPI Cst Entrada'
      FieldName = 'PC_IPI_CST_ENT'
      Origin = 'PC_IPI_CST_ENT'
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_IPI_ALIQ: TBCDField
      DisplayLabel = 'IPI Sa'#237'da (%)'
      FieldName = 'PC_IPI_ALIQ'
      Origin = 'PC_IPI_ALIQ'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CONFPC_IPI_ALIQ_ENT: TBCDField
      DisplayLabel = 'IPI Entrada (%)'
      FieldName = 'PC_IPI_ALIQ_ENT'
      Origin = 'PC_IPI_ALIQ_ENT'
      DisplayFormat = ',0.0000'
      EditFormat = ',0.0000'
      Precision = 18
    end
    object fdqryTB_PRODUTO_CONFPC_MARKUP_MAXIMO: TBCDField
      DisplayLabel = 'Markup M'#225'x.'
      FieldName = 'PC_MARKUP_MAXIMO'
      Origin = 'PC_MARKUP_MAXIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_MARKUP_MINIMO: TBCDField
      DisplayLabel = 'Markup M'#237'n.'
      FieldName = 'PC_MARKUP_MINIMO'
      Origin = 'PC_MARKUP_MINIMO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_VALIDAR_GRUPO_TRIB: TStringField
      DisplayLabel = 'Validar Grupo Tributa'#231#227'o'
      FieldName = 'PC_VALIDAR_GRUPO_TRIB'
      Origin = 'PC_VALIDAR_GRUPO_TRIB'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_MOSTRAR_ESTOQUE_EMP: TStringField
      DisplayLabel = 'Mostrar estoque por empresa'
      FieldName = 'PC_MOSTRAR_ESTOQUE_EMP'
      Origin = 'PC_MOSTRAR_ESTOQUE_EMP'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_ALTERAR_COD_PRODUTO: TStringField
      DisplayLabel = 'Alterar C'#243'digo Produto'
      FieldName = 'PC_ALTERAR_COD_PRODUTO'
      Origin = 'PC_ALTERAR_COD_PRODUTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_CONTRIB_SOCIAL: TStringField
      DisplayLabel = 'Confribui'#231#227'o Social'
      FieldName = 'PC_CONTRIB_SOCIAL'
      Origin = 'PC_CONTRIB_SOCIAL'
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_EXCLUIR_ICMS_BC: TStringField
      DisplayLabel = 'Excluir ICMS BC PIS/COFINS'
      FieldName = 'PC_EXCLUIR_ICMS_BC'
      Origin = 'PC_EXCLUIR_ICMS_BC'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_IPI_ENQ: TStringField
      DisplayLabel = 'Enq. IPI'
      FieldName = 'PC_IPI_ENQ'
      Origin = 'PC_IPI_ENQ'
      Size = 3
    end
    object fdqryTB_PRODUTO_CONFPC_TIPO_COD_FISCAL: TStringField
      DisplayLabel = 'Tipo C'#243'digo Fiscal'
      FieldName = 'PC_TIPO_COD_FISCAL'
      Origin = 'PC_TIPO_COD_FISCAL'
      Size = 3
    end
    object fdqryTB_PRODUTO_CONFPC_SE_REPETIR_COD_FISCAL: TStringField
      DisplayLabel = 'Se Repetir C'#243'digo Fiscal'
      FieldName = 'PC_SE_REPETIR_COD_FISCAL'
      Origin = 'PC_SE_REPETIR_COD_FISCAL'
      Size = 3
    end
    object fdqryTB_PRODUTO_CONFPC_TIPO_PADRAO: TStringField
      DisplayLabel = 'Tipo Padr'#227'o'
      FieldName = 'PC_TIPO_PADRAO'
      Origin = 'PC_TIPO_PADRAO'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_MARKUP_PADRAO: TBCDField
      DisplayLabel = 'Markup Padr'#227'o'
      FieldName = 'PC_MARKUP_PADRAO'
      Origin = 'PC_MARKUP_PADRAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_ESTOQUE_THREAD: TStringField
      DisplayLabel = 'Movimentar Estoque Thread'
      FieldName = 'PC_ESTOQUE_THREAD'
      Origin = 'PC_ESTOQUE_THREAD'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_ICMS_CST: TStringField
      FieldName = 'PC_ICMS_CST'
      Origin = 'PC_ICMS_CST'
      Size = 2
    end
    object fdqryTB_PRODUTO_CONFPC_ICMS_ORIGEM: TStringField
      FieldName = 'PC_ICMS_ORIGEM'
      Origin = 'PC_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_ICMS_CSOSN: TStringField
      FieldName = 'PC_ICMS_CSOSN'
      Origin = 'PC_ICMS_CSOSN'
      Size = 3
    end
    object fdqryTB_PRODUTO_CONFPC_EXCLUIR_IPI_BC: TStringField
      DisplayLabel = 'Excluir IPI BC PIS/COFINS'
      FieldName = 'PC_EXCLUIR_IPI_BC'
      Origin = 'PC_EXCLUIR_IPI_BC'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_CODIGO_BARRAS_INCLUIR: TStringField
      FieldName = 'PC_CODIGO_BARRAS_INCLUIR'
      Origin = 'PC_CODIGO_BARRAS_INCLUIR'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_SOMAR_ST_BC_PIS: TStringField
      DisplayLabel = 'Somar ICMS-ST '#224' base de c'#225'lculo PIS/COFINS - SEM BASE FISCAL'
      FieldName = 'PC_SOMAR_ST_BC_PIS'
      Origin = 'PC_SOMAR_ST_BC_PIS'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_SOMAR_IPI_BC_PIS: TStringField
      DisplayLabel = 'Somar IPI '#224' base de c'#225'lculo PIS/COFINS - SEM BASE FISCAL'
      FieldName = 'PC_SOMAR_IPI_BC_PIS'
      Origin = 'PC_SOMAR_IPI_BC_PIS'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_EXCLUIR_ICMS_ST_BC: TStringField
      DisplayLabel = 'Excluir ICMS ST BC PIS/COFINS'
      FieldName = 'PC_EXCLUIR_ICMS_ST_BC'
      Origin = 'PC_EXCLUIR_ICMS_ST_BC'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_TIPO_CALC_MARKUP: TStringField
      FieldName = 'PC_TIPO_CALC_MARKUP'
      Origin = 'PC_TIPO_CALC_MARKUP'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_PRECO_POR_EMPRESA: TStringField
      DisplayLabel = 'Pre'#231'o por Empresa'
      FieldName = 'PC_PRECO_POR_EMPRESA'
      Origin = 'PC_PRECO_POR_EMPRESA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_PRECO_EMPRESA_VENDA: TStringField
      FieldName = 'PC_PRECO_EMPRESA_VENDA'
      Origin = 'PC_PRECO_EMPRESA_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_EXCLUIR_DIFAL_PIS: TStringField
      DisplayLabel = 'Excluir Difal BC PIS/COFINS'
      FieldName = 'PC_EXCLUIR_DIFAL_PIS'
      Origin = 'PC_EXCLUIR_DIFAL_PIS'
      Size = 1
    end
    object fdqryTB_PRODUTO_CONFPC_SQL_NR_CONTROLE: TBlobField
      FieldName = 'PC_SQL_NR_CONTROLE'
      Origin = 'PC_SQL_NR_CONTROLE'
    end
  end
  object dsTB_PRODUTO_CONF: TDataSource
    DataSet = fdqryTB_PRODUTO_CONF
    Left = 130
    Top = 150
  end
  object fdqryTB_PRODUTO_PRECO_ARREDONDAR: TFDQuery
    FieldOptions.UpdatePersistent = True
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    FormatOptions.AssignedValues = [fvMaxBcdPrecision]
    FormatOptions.MaxBcdPrecision = 20
    SQL.Strings = (
      'select'
      ''
      '* from TB_PRODUTO_PRECO_ARREDONDAR')
    Left = 130
    Top = 240
    object fdqryTB_PRODUTO_PRECO_ARREDONDARPRDA_DE: TFMTBCDField
      DisplayLabel = 'De'
      FieldName = 'PRDA_DE'
      Origin = 'PRDA_DE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_ARREDONDARPRDA_ATE: TFMTBCDField
      DisplayLabel = 'At'#233
      FieldName = 'PRDA_ATE'
      Origin = 'PRDA_ATE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_ARREDONDARPRDA_PARA: TFMTBCDField
      DisplayLabel = 'Arredondar para'
      FieldName = 'PRDA_PARA'
      Origin = 'PRDA_PARA'
      Precision = 18
      Size = 6
    end
  end
  object dsTB_PRODUTO_ARREDONDAR: TDataSource
    DataSet = fdqryTB_PRODUTO_PRECO_ARREDONDAR
    Left = 130
    Top = 320
  end
  object fdqryTB_PRODUTO_PRECO_CONF: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = DMProduto.fdtrnsProduto
    SQL.Strings = (
      'select tb_produto_preco_conf.* from tb_produto_preco_conf'
      'where'
      '  tb_produto_preco_conf.ppc_empresa = :ppc_empresa')
    Left = 460
    Top = 241
    ParamData = <
      item
        Name = 'PPC_EMPRESA'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_PRODUTO_PRECO_CONFPPC_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'PPC_EMPRESA'
      Origin = 'PPC_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_BASE_CUSTO: TStringField
      DisplayLabel = 'Base Custo'
      FieldName = 'PPC_BASE_CUSTO'
      Origin = 'PPC_BASE_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESC_CUSTO: TStringField
      FieldName = 'PPC_TIPO_DESC_CUSTO'
      Origin = 'PPC_TIPO_DESC_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCONTO_CUSTO: TFMTBCDField
      FieldName = 'PPC_DESCONTO_CUSTO'
      Origin = 'PPC_DESCONTO_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESP_CUSTO: TStringField
      FieldName = 'PPC_TIPO_DESP_CUSTO'
      Origin = 'PPC_TIPO_DESP_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESPESAS_CUSTO: TFMTBCDField
      FieldName = 'PPC_DESPESAS_CUSTO'
      Origin = 'PPC_DESPESAS_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ST_CUSTO: TStringField
      FieldName = 'PPC_TIPO_ST_CUSTO'
      Origin = 'PPC_TIPO_ST_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_ST_CUSTO: TFMTBCDField
      FieldName = 'PPC_ICMS_ST_CUSTO'
      Origin = 'PPC_ICMS_ST_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IPI_CUSTO: TStringField
      FieldName = 'PPC_TIPO_IPI_CUSTO'
      Origin = 'PPC_TIPO_IPI_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_IPI_CUSTO: TFMTBCDField
      FieldName = 'PPC_IPI_CUSTO'
      Origin = 'PPC_IPI_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_FCP_CUSTO: TStringField
      FieldName = 'PPC_TIPO_FCP_CUSTO'
      Origin = 'PPC_TIPO_FCP_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FCP_ST_CUSTO: TFMTBCDField
      FieldName = 'PPC_FCP_ST_CUSTO'
      Origin = 'PPC_FCP_ST_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_BASE_PRECO: TStringField
      FieldName = 'PPC_BASE_PRECO'
      Origin = 'PPC_BASE_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCONTO_PRECO: TFMTBCDField
      FieldName = 'PPC_DESCONTO_PRECO'
      Origin = 'PPC_DESCONTO_PRECO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_IMPOSTOS_PRECO: TFMTBCDField
      FieldName = 'PPC_IMPOSTOS_PRECO'
      Origin = 'PPC_IMPOSTOS_PRECO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESPESAS_PRECO: TFMTBCDField
      FieldName = 'PPC_DESPESAS_PRECO'
      Origin = 'PPC_DESPESAS_PRECO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_COMISSAO_VENDA: TFMTBCDField
      FieldName = 'PPC_COMISSAO_VENDA'
      Origin = 'PPC_COMISSAO_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_LUCRO_DESEJADO: TFMTBCDField
      FieldName = 'PPC_LUCRO_DESEJADO'
      Origin = 'PPC_LUCRO_DESEJADO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CALCULO: TStringField
      FieldName = 'PPC_TIPO_CALCULO'
      Origin = 'PPC_TIPO_CALCULO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IMPOSTO_CUSTO: TStringField
      FieldName = 'PPC_TIPO_IMPOSTO_CUSTO'
      Origin = 'PPC_TIPO_IMPOSTO_CUSTO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_IMPOSTO_CUSTO: TFMTBCDField
      FieldName = 'PPC_IMPOSTO_CUSTO'
      Origin = 'PPC_IMPOSTO_CUSTO'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_VENDA: TFMTBCDField
      FieldName = 'PPC_ICMS_VENDA'
      Origin = 'PPC_ICMS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_CASAS_DECIMAIS: TIntegerField
      FieldName = 'PPC_CASAS_DECIMAIS'
      Origin = 'PPC_CASAS_DECIMAIS'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_ICMS_COMPRA: TFMTBCDField
      FieldName = 'PPC_ICMS_COMPRA'
      Origin = 'PPC_ICMS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_PIS_VENDA: TFMTBCDField
      FieldName = 'PPC_PIS_VENDA'
      Origin = 'PPC_PIS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_COFINS_VENDA: TFMTBCDField
      FieldName = 'PPC_COFINS_VENDA'
      Origin = 'PPC_COFINS_VENDA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_PIS_COMPRA: TFMTBCDField
      FieldName = 'PPC_PIS_COMPRA'
      Origin = 'PPC_PIS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_COFINS_COMPRA: TFMTBCDField
      FieldName = 'PPC_COFINS_COMPRA'
      Origin = 'PPC_COFINS_COMPRA'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ICMS_COMPRA: TStringField
      FieldName = 'PPC_TIPO_ICMS_COMPRA'
      Origin = 'PPC_TIPO_ICMS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_PIS_COMPRA: TStringField
      FieldName = 'PPC_TIPO_PIS_COMPRA'
      Origin = 'PPC_TIPO_PIS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COFINS_COMPRA: TStringField
      FieldName = 'PPC_TIPO_COFINS_COMPRA'
      Origin = 'PPC_TIPO_COFINS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_1: TStringField
      FieldName = 'PPC_DESCRICAO_CUSTO_1'
      Origin = 'PPC_DESCRICAO_CUSTO_1'
      Size = 50
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_1: TStringField
      FieldName = 'PPC_TIPO_CUSTO_1'
      Origin = 'PPC_TIPO_CUSTO_1'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_1: TFMTBCDField
      FieldName = 'PPC_VALOR_CUSTO_1'
      Origin = 'PPC_VALOR_CUSTO_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_1: TIntegerField
      FieldName = 'PPC_FORMULA_CUSTO_1'
      Origin = 'PPC_FORMULA_CUSTO_1'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_2: TStringField
      FieldName = 'PPC_DESCRICAO_CUSTO_2'
      Origin = 'PPC_DESCRICAO_CUSTO_2'
      Size = 50
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_2: TStringField
      FieldName = 'PPC_TIPO_CUSTO_2'
      Origin = 'PPC_TIPO_CUSTO_2'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_2: TFMTBCDField
      FieldName = 'PPC_VALOR_CUSTO_2'
      Origin = 'PPC_VALOR_CUSTO_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_2: TIntegerField
      FieldName = 'PPC_FORMULA_CUSTO_2'
      Origin = 'PPC_FORMULA_CUSTO_2'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_CUSTO_3: TStringField
      FieldName = 'PPC_DESCRICAO_CUSTO_3'
      Origin = 'PPC_DESCRICAO_CUSTO_3'
      Size = 50
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_CUSTO_3: TStringField
      FieldName = 'PPC_TIPO_CUSTO_3'
      Origin = 'PPC_TIPO_CUSTO_3'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_CUSTO_3: TFMTBCDField
      FieldName = 'PPC_VALOR_CUSTO_3'
      Origin = 'PPC_VALOR_CUSTO_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_CUSTO_3: TIntegerField
      FieldName = 'PPC_FORMULA_CUSTO_3'
      Origin = 'PPC_FORMULA_CUSTO_3'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_1: TStringField
      FieldName = 'PPC_DESCRICAO_VENDA_1'
      Origin = 'PPC_DESCRICAO_VENDA_1'
      Size = 50
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_1: TStringField
      FieldName = 'PPC_TIPO_VENDA_1'
      Origin = 'PPC_TIPO_VENDA_1'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_1: TFMTBCDField
      FieldName = 'PPC_VALOR_VENDA_1'
      Origin = 'PPC_VALOR_VENDA_1'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_1: TIntegerField
      FieldName = 'PPC_FORMULA_VENDA_1'
      Origin = 'PPC_FORMULA_VENDA_1'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_2: TStringField
      FieldName = 'PPC_DESCRICAO_VENDA_2'
      Origin = 'PPC_DESCRICAO_VENDA_2'
      Size = 50
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_2: TStringField
      FieldName = 'PPC_TIPO_VENDA_2'
      Origin = 'PPC_TIPO_VENDA_2'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_2: TFMTBCDField
      FieldName = 'PPC_VALOR_VENDA_2'
      Origin = 'PPC_VALOR_VENDA_2'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_2: TIntegerField
      FieldName = 'PPC_FORMULA_VENDA_2'
      Origin = 'PPC_FORMULA_VENDA_2'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_DESCRICAO_VENDA_3: TStringField
      FieldName = 'PPC_DESCRICAO_VENDA_3'
      Origin = 'PPC_DESCRICAO_VENDA_3'
      Size = 50
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_VENDA_3: TStringField
      FieldName = 'PPC_TIPO_VENDA_3'
      Origin = 'PPC_TIPO_VENDA_3'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_VALOR_VENDA_3: TFMTBCDField
      FieldName = 'PPC_VALOR_VENDA_3'
      Origin = 'PPC_VALOR_VENDA_3'
      Precision = 18
      Size = 6
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_VENDA_3: TIntegerField
      FieldName = 'PPC_FORMULA_VENDA_3'
      Origin = 'PPC_FORMULA_VENDA_3'
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_ICMS_VENDA: TStringField
      FieldName = 'PPC_TIPO_ICMS_VENDA'
      Origin = 'PPC_TIPO_ICMS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_PIS_VENDA: TStringField
      FieldName = 'PPC_TIPO_PIS_VENDA'
      Origin = 'PPC_TIPO_PIS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COFINS_VENDA: TStringField
      FieldName = 'PPC_TIPO_COFINS_VENDA'
      Origin = 'PPC_TIPO_COFINS_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_IMPOSTOS_PRECO: TStringField
      FieldName = 'PPC_TIPO_IMPOSTOS_PRECO'
      Origin = 'PPC_TIPO_IMPOSTOS_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_DESPESAS_PRECO: TStringField
      FieldName = 'PPC_TIPO_DESPESAS_PRECO'
      Origin = 'PPC_TIPO_DESPESAS_PRECO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_LUCRO_DESEJADO: TStringField
      FieldName = 'PPC_TIPO_LUCRO_DESEJADO'
      Origin = 'PPC_TIPO_LUCRO_DESEJADO'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_COMISSAO_VENDA: TStringField
      FieldName = 'PPC_TIPO_COMISSAO_VENDA'
      Origin = 'PPC_TIPO_COMISSAO_VENDA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_TIPO_BCICMS_COMPRA: TStringField
      DisplayLabel = 'Tipo BC ICMS'
      FieldName = 'PPC_TIPO_BCICMS_COMPRA'
      Origin = 'PPC_TIPO_BCICMS_COMPRA'
      Size = 1
    end
    object fdqryTB_PRODUTO_PRECO_CONFPPC_FORMULA_BCICMS: TIntegerField
      DisplayLabel = 'F'#243'rmula BC ICMS'
      FieldName = 'PPC_FORMULA_BCICMS'
      Origin = 'PPC_FORMULA_BCICMS'
    end
  end
  object dsTB_PRODUTO_PRECO_CONF: TDataSource
    DataSet = fdqryTB_PRODUTO_PRECO_CONF
    Left = 460
    Top = 320
  end
end
