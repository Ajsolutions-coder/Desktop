object DMFCI: TDMFCI
  OldCreateOrder = False
  Height = 374
  Width = 638
  object fdqryTB_FCI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFCI
    SQL.Strings = (
      'select '
      '    tb_fci.fci_empresa,'
      '    tb_fci.fci_id,'
      '    tb_fci.fci_status,'
      '    tb_fci.fci_mes,'
      '    tb_fci.fci_ano,'
      '    tb_fci.fci_dt_inicial,'
      '    tb_fci.fci_dt_final,'
      '    tb_fci.fci_usuario,'
      '    tb_fci.fci_dt_emissao,'
      '    tb_fci.fci_dt_lancamento,'
      '    tb_fci.fci_dt_recepcao,'
      '    tb_fci.fci_dt_validacao,'
      '    tb_fci.fci_versao,'
      '    tb_fci.fci_hash_code,'
      '    tb_fci.fci_cod_recepcao,'
      '    tb_fci.fci_indicador_validacao,'
      '    tb_fci.fci_arquivo,'
      '    tb_fci.fci_caminho_arquivo,'
      '    tb_fci.fci_arq_retorno,'
      '    tb_fci.fci_caminho_arq_retorno'
      'from tb_fci'
      'where '
      '   ('
      '      (tb_fci.fci_empresa = :fci_empresa)'
      '   and '
      '      (tb_fci.fci_id = :fci_id)'
      '   )')
    Left = 72
    Top = 88
    ParamData = <
      item
        Name = 'FCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FCI_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_FCIFCI_EMPRESA: TIntegerField
      FieldName = 'FCI_EMPRESA'
      Origin = 'FCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FCIFCI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FCI_ID'
      Origin = 'FCI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_FCIFCI_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FCI_USUARIO'
      Origin = 'FCI_USUARIO'
    end
    object fdqryTB_FCIFCI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FCI_DT_EMISSAO'
      Origin = 'FCI_DT_EMISSAO'
    end
    object fdqryTB_FCIFCI_DT_RECEPCAO: TSQLTimeStampField
      DisplayLabel = 'Dt.Recep'#231#227'o'
      FieldName = 'FCI_DT_RECEPCAO'
      Origin = 'FCI_DT_RECEPCAO'
    end
    object fdqryTB_FCIFCI_DT_VALIDACAO: TSQLTimeStampField
      DisplayLabel = 'Dt.Valida'#231#227'o'
      FieldName = 'FCI_DT_VALIDACAO'
      Origin = 'FCI_DT_VALIDACAO'
    end
    object fdqryTB_FCIFCI_VERSAO: TStringField
      DisplayLabel = 'Vers'#227'o'
      FieldName = 'FCI_VERSAO'
      Origin = 'FCI_VERSAO'
      Size = 10
    end
    object fdqryTB_FCIFCI_HASH_CODE: TStringField
      DisplayLabel = 'Hash Code'
      FieldName = 'FCI_HASH_CODE'
      Origin = 'FCI_HASH_CODE'
      Size = 50
    end
    object fdqryTB_FCIFCI_INDICADOR_VALIDACAO: TStringField
      DisplayLabel = 'Indicador Valida'#231#227'o'
      FieldName = 'FCI_INDICADOR_VALIDACAO'
      Origin = 'FCI_INDICADOR_VALIDACAO'
    end
    object fdqryTB_FCIFCI_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'FCI_MES'
      Origin = 'FCI_MES'
    end
    object fdqryTB_FCIFCI_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'FCI_ANO'
      Origin = 'FCI_ANO'
    end
    object fdqryTB_FCIFCI_DT_INICIAL: TDateField
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'FCI_DT_INICIAL'
      Origin = 'FCI_DT_INICIAL'
    end
    object fdqryTB_FCIFCI_DT_FINAL: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'FCI_DT_FINAL'
      Origin = 'FCI_DT_FINAL'
    end
    object fdqryTB_FCIFCI_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FCI_DT_LANCAMENTO'
      Origin = 'FCI_DT_LANCAMENTO'
    end
    object fdqryTB_FCIFCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FCI_STATUS'
      Origin = 'FCI_STATUS'
      Size = 1
    end
    object fdqryTB_FCIFCI_COD_RECEPCAO: TStringField
      DisplayLabel = 'C'#243'digo Recep'#231#227'o'
      FieldName = 'FCI_COD_RECEPCAO'
      Origin = 'FCI_COD_RECEPCAO'
      Size = 50
    end
    object fdqryTB_FCIFCI_ARQUIVO: TBlobField
      DisplayLabel = 'Arquivo Gerado'
      FieldName = 'FCI_ARQUIVO'
      Origin = 'FCI_ARQUIVO'
    end
    object fdqryTB_FCIFCI_CAMINHO_ARQUIVO: TStringField
      DisplayLabel = 'Cminho Arquivo Gerado'
      FieldName = 'FCI_CAMINHO_ARQUIVO'
      Origin = 'FCI_CAMINHO_ARQUIVO'
      Size = 300
    end
    object fdqryTB_FCIFCI_ARQ_RETORNO: TBlobField
      DisplayLabel = 'Arquivo Retorno'
      FieldName = 'FCI_ARQ_RETORNO'
      Origin = 'FCI_ARQ_RETORNO'
    end
    object fdqryTB_FCIFCI_CAMINHO_ARQ_RETORNO: TStringField
      DisplayLabel = 'Caminho Arquivo Retorno'
      FieldName = 'FCI_CAMINHO_ARQ_RETORNO'
      Origin = 'FCI_CAMINHO_ARQ_RETORNO'
      Size = 300
    end
  end
  object fdqryLISTA_FCI_PRODUTO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFCI
    SQL.Strings = (
      'select '
      '    tb_fci_produto.fcip_empresa,'
      '    tb_fci_produto.fcip_fci,'
      '    tb_fci_produto.fcip_produto,'
      '    tb_fci_produto.fcip_nome_produto,'
      '    tb_fci_produto.fcip_ncm,'
      '    tb_fci_produto.fcip_gtin,'
      '    tb_fci_produto.fcip_unidade,'
      '    tb_fci_produto.fcip_valor_saida_interestadual,'
      '    tb_fci_produto.fcip_valor_parcela_importacao,'
      '    tb_fci_produto.fcip_ci_atual,'
      '    tb_fci_produto.fcip_conteudo_importacao,'
      '    tb_fci_produto.fcip_codigo_fci,'
      '    tb_fci_produto.fcip_indicador_validacao,'
      '    tb_fci_produto.fcip_valor_total_saida,'
      '    tb_fci_produto.fcip_qtde_saida,'
      '    tb_fci_produto.fcip_valor_icms_saida,'
      '    tb_fci_produto.fcip_valor_ipi_saida,'
      '    tb_fci_produto.fcip_valor_total_importacao,'
      '    tb_fci_produto.fcip_qtde_importacao,'
      '    tb_fci_produto.fcip_valor_icms_importacao,'
      '    tb_fci_produto.fcip_valor_ipi_importacao'
      'from tb_fci_produto'
      'where '
      '   ('
      '      (tb_fci_produto.fcip_empresa = :fcip_empresa)'
      '   and '
      '      (tb_fci_produto.fcip_fci = :fcip_fci)'
      '   )'
      'order by tb_fci_produto.fcip_nome_produto')
    Left = 296
    Top = 88
    ParamData = <
      item
        Name = 'FCIP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FCIP_FCI'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FCI_PRODUTOFCIP_EMPRESA: TIntegerField
      FieldName = 'FCIP_EMPRESA'
      Origin = 'FCIP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_FCI: TIntegerField
      DisplayLabel = 'FCI'
      FieldName = 'FCIP_FCI'
      Origin = 'FCIP_FCI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_PRODUTO: TIntegerField
      DisplayLabel = 'Produto'
      FieldName = 'FCIP_PRODUTO'
      Origin = 'FCIP_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_NOME_PRODUTO: TStringField
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'FCIP_NOME_PRODUTO'
      Origin = 'FCIP_NOME_PRODUTO'
      Size = 100
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_NCM: TStringField
      DisplayLabel = 'NCM'
      FieldName = 'FCIP_NCM'
      Origin = 'FCIP_NCM'
      Size = 10
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_GTIN: TStringField
      DisplayLabel = 'GTIN'
      FieldName = 'FCIP_GTIN'
      Origin = 'FCIP_GTIN'
      Size = 14
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_UNIDADE: TStringField
      DisplayLabel = 'Unid. Medida'
      FieldName = 'FCIP_UNIDADE'
      Origin = 'FCIP_UNIDADE'
      Size = 6
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_SAIDA_INTERESTADUAL: TBCDField
      DisplayLabel = 'Valor Sa'#237'das'
      FieldName = 'FCIP_VALOR_SAIDA_INTERESTADUAL'
      Origin = 'FCIP_VALOR_SAIDA_INTERESTADUAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_PARCELA_IMPORTACAO: TBCDField
      DisplayLabel = 'Parcela Importa'#231#227'o'
      FieldName = 'FCIP_VALOR_PARCELA_IMPORTACAO'
      Origin = 'FCIP_VALOR_PARCELA_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_CONTEUDO_IMPORTACAO: TBCDField
      DisplayLabel = 'CI (%)'
      FieldName = 'FCIP_CONTEUDO_IMPORTACAO'
      Origin = 'FCIP_CONTEUDO_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_CODIGO_FCI: TStringField
      DisplayLabel = 'C'#243'digo FCI'
      FieldName = 'FCIP_CODIGO_FCI'
      Origin = 'FCIP_CODIGO_FCI'
      Size = 50
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_INDICADOR_VALIDACAO: TStringField
      DisplayLabel = 'Indicador Valida'#231#227'o'
      FieldName = 'FCIP_INDICADOR_VALIDACAO'
      Origin = 'FCIP_INDICADOR_VALIDACAO'
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_TOTAL_SAIDA: TBCDField
      DisplayLabel = 'Total Sa'#237'da'
      FieldName = 'FCIP_VALOR_TOTAL_SAIDA'
      Origin = 'FCIP_VALOR_TOTAL_SAIDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_QTDE_SAIDA: TBCDField
      DisplayLabel = 'Qtde Sa'#237'da'
      FieldName = 'FCIP_QTDE_SAIDA'
      Origin = 'FCIP_QTDE_SAIDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_ICMS_SAIDA: TBCDField
      DisplayLabel = 'ICMS Sa'#237'da'
      FieldName = 'FCIP_VALOR_ICMS_SAIDA'
      Origin = 'FCIP_VALOR_ICMS_SAIDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_IPI_SAIDA: TBCDField
      DisplayLabel = 'IPI Sa'#237'da'
      FieldName = 'FCIP_VALOR_IPI_SAIDA'
      Origin = 'FCIP_VALOR_IPI_SAIDA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_TOTAL_IMPORTACAO: TBCDField
      DisplayLabel = 'Total Importa'#231#227'o'
      FieldName = 'FCIP_VALOR_TOTAL_IMPORTACAO'
      Origin = 'FCIP_VALOR_TOTAL_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_ICMS_IMPORTACAO: TBCDField
      DisplayLabel = 'ICMS Importa'#231#227'o'
      FieldName = 'FCIP_VALOR_ICMS_IMPORTACAO'
      Origin = 'FCIP_VALOR_ICMS_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_VALOR_IPI_IMPORTACAO: TBCDField
      DisplayLabel = 'IPI Importa'#231#227'o'
      FieldName = 'FCIP_VALOR_IPI_IMPORTACAO'
      Origin = 'FCIP_VALOR_IPI_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_QTDE_IMPORTACAO: TBCDField
      DisplayLabel = 'Qtde Importa'#231#227'o'
      FieldName = 'FCIP_QTDE_IMPORTACAO'
      Origin = 'FCIP_QTDE_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_PRODUTOFCIP_CI_ATUAL: TBCDField
      DisplayLabel = 'CI% Atual'
      FieldName = 'FCIP_CI_ATUAL'
      Origin = 'FCIP_CI_ATUAL'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsTB_FCI: TDataSource
    DataSet = fdqryTB_FCI
    Left = 72
    Top = 136
  end
  object dsLISTA_FCI_PRODUTO: TDataSource
    DataSet = fdqryLISTA_FCI_PRODUTO
    Left = 296
    Top = 137
  end
  object fdtrnsFCI: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 40
    Top = 24
  end
  object fdqryLISTA_FCI: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFCI
    SQL.Strings = (
      'select '
      '    tb_fci.fci_empresa,'
      '    tb_fci.fci_id,'
      '    tb_fci.fci_status,'
      '    tb_fci.fci_mes,'
      '    tb_fci.fci_ano,'
      '    tb_fci.fci_dt_inicial,'
      '    tb_fci.fci_dt_final,'
      '    tb_fci.fci_usuario,'
      '    tb_fci.fci_dt_emissao,'
      '    tb_fci.fci_dt_lancamento,'
      '    tb_fci.fci_dt_recepcao,'
      '    tb_fci.fci_dt_validacao,'
      '    tb_fci.fci_versao,'
      '    tb_fci.fci_hash_code,'
      '    tb_fci.fci_cod_recepcao,'
      '    tb_fci.fci_indicador_validacao,'
      '    tb_usuario.usu_nome'
      'from tb_fci'
      
        '   left outer join tb_usuario on (tb_fci.fci_usuario = tb_usuari' +
        'o.usu_id)'
      'where '
      '   ('
      '      (tb_fci.fci_empresa = :fci_empresa)'
      '   )'
      'order by tb_fci.fci_id desc')
    Left = 168
    Top = 88
    ParamData = <
      item
        Name = 'FCI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_FCIFCI_EMPRESA: TIntegerField
      FieldName = 'FCI_EMPRESA'
      Origin = 'FCI_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCIFCI_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'FCI_ID'
      Origin = 'FCI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCIFCI_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'FCI_USUARIO'
      Origin = 'FCI_USUARIO'
    end
    object fdqryLISTA_FCIFCI_DT_EMISSAO: TDateField
      DisplayLabel = 'Dt. Emiss'#227'o'
      FieldName = 'FCI_DT_EMISSAO'
      Origin = 'FCI_DT_EMISSAO'
    end
    object fdqryLISTA_FCIFCI_DT_RECEPCAO: TSQLTimeStampField
      DisplayLabel = 'Dt.Recep'#231#227'o'
      FieldName = 'FCI_DT_RECEPCAO'
      Origin = 'FCI_DT_RECEPCAO'
    end
    object fdqryLISTA_FCIFCI_DT_VALIDACAO: TSQLTimeStampField
      DisplayLabel = 'Dt.Valida'#231#227'o'
      FieldName = 'FCI_DT_VALIDACAO'
      Origin = 'FCI_DT_VALIDACAO'
    end
    object fdqryLISTA_FCIFCI_VERSAO: TStringField
      DisplayLabel = 'Vers'#227'o'
      FieldName = 'FCI_VERSAO'
      Origin = 'FCI_VERSAO'
      Size = 10
    end
    object fdqryLISTA_FCIFCI_HASH_CODE: TStringField
      DisplayLabel = 'Hash Code'
      FieldName = 'FCI_HASH_CODE'
      Origin = 'FCI_HASH_CODE'
      Size = 50
    end
    object fdqryLISTA_FCIFCI_INDICADOR_VALIDACAO: TStringField
      DisplayLabel = 'Indicador Valida'#231#227'o'
      FieldName = 'FCI_INDICADOR_VALIDACAO'
      Origin = 'FCI_INDICADOR_VALIDACAO'
    end
    object fdqryLISTA_FCIUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryLISTA_FCIFCI_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e hora lan'#231'amento'
      FieldName = 'FCI_DT_LANCAMENTO'
      Origin = 'FCI_DT_LANCAMENTO'
    end
    object fdqryLISTA_FCIFCI_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'FCI_STATUS'
      Origin = 'FCI_STATUS'
      Size = 1
    end
    object fdqryLISTA_FCIFCI_MES: TIntegerField
      DisplayLabel = 'M'#234's'
      FieldName = 'FCI_MES'
      Origin = 'FCI_MES'
    end
    object fdqryLISTA_FCIFCI_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'FCI_ANO'
      Origin = 'FCI_ANO'
    end
    object fdqryLISTA_FCIFCI_DT_INICIAL: TDateField
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'FCI_DT_INICIAL'
      Origin = 'FCI_DT_INICIAL'
    end
    object fdqryLISTA_FCIFCI_DT_FINAL: TDateField
      DisplayLabel = 'Dt. Final'
      FieldName = 'FCI_DT_FINAL'
      Origin = 'FCI_DT_FINAL'
    end
    object fdqryLISTA_FCIFCI_COD_RECEPCAO: TStringField
      DisplayLabel = 'C'#243'digo Recep'#231#227'o'
      FieldName = 'FCI_COD_RECEPCAO'
      Origin = 'FCI_COD_RECEPCAO'
      Size = 50
    end
  end
  object dsLISTA_FCI: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_FCI
    Left = 168
    Top = 136
  end
  object fdqryLISTA_FCI_INSUMOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsFCI
    SQL.Strings = (
      'select '
      '    tb_fci_insumos.fcii_empresa,'
      '    tb_fci_insumos.fcii_fci,'
      '    tb_fci_insumos.fcii_produto,'
      '    tb_fci_insumos.fcii_insumo,'
      '    tb_fci_insumos.fcii_quantidade,'
      '    tb_fci_insumos.fcii_icms_origem,'
      '    tb_fci_insumos.fcii_valor_compra,'
      '    tb_fci_insumos.fcii_qtde_compra,'
      '    tb_fci_insumos.fcii_valor_medio,'
      '    tb_fci_insumos.fcii_valor_importado,'
      '    tb_fci_insumos.fcii_importacao,'
      '    tb_fci_insumos.fcii_unidade,'
      '    tb_produto.prd_descricao'
      'from tb_fci_insumos'
      
        '   inner join tb_produto on (tb_fci_insumos.fcii_empresa = tb_pr' +
        'oduto.prd_empresa) and (tb_fci_insumos.fcii_insumo = tb_produto.' +
        'prd_id)'
      'where '
      '   ('
      '      (tb_fci_insumos.fcii_empresa = :fcii_empresa)'
      '   and '
      '      (tb_fci_insumos.fcii_fci = :fcii_fci)'
      '   )')
    Left = 456
    Top = 88
    ParamData = <
      item
        Name = 'FCII_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'FCII_FCI'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_FCI_INSUMOSFCII_EMPRESA: TIntegerField
      FieldName = 'FCII_EMPRESA'
      Origin = 'FCII_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_INSUMOSFCII_FCI: TIntegerField
      FieldName = 'FCII_FCI'
      Origin = 'FCII_FCI'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_INSUMOSFCII_PRODUTO: TIntegerField
      FieldName = 'FCII_PRODUTO'
      Origin = 'FCII_PRODUTO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_INSUMOSFCII_INSUMO: TIntegerField
      DisplayLabel = 'Insumo'
      FieldName = 'FCII_INSUMO'
      Origin = 'FCII_INSUMO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_FCI_INSUMOSFCII_QUANTIDADE: TBCDField
      DisplayLabel = 'Qtde. Unit'#225'rio'
      FieldName = 'FCII_QUANTIDADE'
      Origin = 'FCII_QUANTIDADE'
      Precision = 18
    end
    object fdqryLISTA_FCI_INSUMOSFCII_ICMS_ORIGEM: TStringField
      DisplayLabel = 'Origem'
      FieldName = 'FCII_ICMS_ORIGEM'
      Origin = 'FCII_ICMS_ORIGEM'
      Size = 1
    end
    object fdqryLISTA_FCI_INSUMOSFCII_VALOR_COMPRA: TBCDField
      DisplayLabel = 'Valor Compra'
      FieldName = 'FCII_VALOR_COMPRA'
      Origin = 'FCII_VALOR_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_INSUMOSFCII_QTDE_COMPRA: TBCDField
      DisplayLabel = 'Qtde Comprada'
      FieldName = 'FCII_QTDE_COMPRA'
      Origin = 'FCII_QTDE_COMPRA'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
    end
    object fdqryLISTA_FCI_INSUMOSFCII_VALOR_MEDIO: TBCDField
      DisplayLabel = 'Valor M'#233'dio'
      FieldName = 'FCII_VALOR_MEDIO'
      Origin = 'FCII_VALOR_MEDIO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_INSUMOSFCII_IMPORTACAO: TBCDField
      DisplayLabel = 'Importa'#231#227'o(%)'
      FieldName = 'FCII_IMPORTACAO'
      Origin = 'FCII_IMPORTACAO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
    object fdqryLISTA_FCI_INSUMOSFCII_UNIDADE: TStringField
      DisplayLabel = 'UN'
      FieldName = 'FCII_UNIDADE'
      Origin = 'FCII_UNIDADE'
      Size = 3
    end
    object fdqryLISTA_FCI_INSUMOSPRD_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o Produto'
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_FCI_INSUMOSFCII_VALOR_IMPORTADO: TBCDField
      DisplayLabel = 'Valor Importa'#231#227'o'
      FieldName = 'FCII_VALOR_IMPORTADO'
      Origin = 'FCII_VALOR_IMPORTADO'
      DisplayFormat = ',0.00'
      EditFormat = ',0.00'
      Precision = 18
      Size = 2
    end
  end
  object dsLISTA_FCI_INSUMOS: TDataSource
    DataSet = fdqryLISTA_FCI_INSUMOS
    Left = 456
    Top = 136
  end
end
