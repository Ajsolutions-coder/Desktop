object DMCargaBalanca: TDMCargaBalanca
  OldCreateOrder = False
  Height = 294
  Width = 680
  object fdtrnsCargaBalanca: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 88
    Top = 48
  end
  object fdqryLISTA_PROD_CARGA_BALANCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCargaBalanca
    SQL.Strings = (
      'select '
      '    tb_prod_carga_balanca.cbal_empresa,'
      '    tb_prod_carga_balanca.cbal_id,'
      '    tb_prod_carga_balanca.cbal_usuario,'
      '    tb_prod_carga_balanca.cbal_dt_lancamento,'
      '    tb_prod_carga_balanca.cbal_dt_emissao,'
      '    tb_prod_carga_balanca.cbal_caminho_arquivo,'
      '    tb_prod_carga_balanca.cbal_modelo_balanca,'
      '    tb_usuario.usu_nome'
      'from tb_prod_carga_balanca'
      
        '   left outer join tb_usuario on (tb_prod_carga_balanca.cbal_usu' +
        'ario = tb_usuario.usu_id)'
      'where '
      '   ('
      '      (tb_prod_carga_balanca.cbal_empresa = :cbal_empresa)'
      '   )'
      'order by tb_prod_carga_balanca.cbal_id desc')
    Left = 104
    Top = 128
    ParamData = <
      item
        Name = 'CBAL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_EMPRESA: TIntegerField
      FieldName = 'CBAL_EMPRESA'
      Origin = 'CBAL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CBAL_ID'
      Origin = 'CBAL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CBAL_USUARIO'
      Origin = 'CBAL_USUARIO'
    end
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Carga'
      FieldName = 'CBAL_DT_LANCAMENTO'
      Origin = 'CBAL_DT_LANCAMENTO'
    end
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Carga'
      FieldName = 'CBAL_DT_EMISSAO'
      Origin = 'CBAL_DT_EMISSAO'
    end
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO: TStringField
      DisplayLabel = 'Caminho Arquivo'
      FieldName = 'CBAL_CAMINHO_ARQUIVO'
      Origin = 'CBAL_CAMINHO_ARQUIVO'
      Size = 500
    end
    object fdqryLISTA_PROD_CARGA_BALANCACBAL_MODELO_BALANCA: TStringField
      DisplayLabel = 'Modelo Balan'#231'a'
      FieldName = 'CBAL_MODELO_BALANCA'
      Origin = 'CBAL_MODELO_BALANCA'
      Size = 1
    end
    object fdqryLISTA_PROD_CARGA_BALANCAUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Usu'#225'rio'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryTB_PROD_CARGA_BALANCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCargaBalanca
    SQL.Strings = (
      'select '
      '    tb_prod_carga_balanca.cbal_empresa,'
      '    tb_prod_carga_balanca.cbal_id,'
      '    tb_prod_carga_balanca.cbal_usuario,'
      '    tb_prod_carga_balanca.cbal_dt_lancamento,'
      '    tb_prod_carga_balanca.cbal_dt_emissao,'
      '    tb_prod_carga_balanca.cbal_caminho_arquivo,'
      '    tb_prod_carga_balanca.cbal_modelo_balanca'
      'from tb_prod_carga_balanca'
      'where '
      '   ('
      '      (tb_prod_carga_balanca.cbal_empresa = :cbal_empresa)'
      '    and'
      '     (tb_prod_carga_balanca.cbal_id = :cbal_id)'
      '   )')
    Left = 288
    Top = 128
    ParamData = <
      item
        Name = 'CBAL_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CBAL_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PROD_CARGA_BALANCACBAL_EMPRESA: TIntegerField
      FieldName = 'CBAL_EMPRESA'
      Origin = 'CBAL_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_CARGA_BALANCACBAL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CBAL_ID'
      Origin = 'CBAL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PROD_CARGA_BALANCACBAL_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'CBAL_USUARIO'
      Origin = 'CBAL_USUARIO'
    end
    object fdqryTB_PROD_CARGA_BALANCACBAL_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Carga'
      FieldName = 'CBAL_DT_LANCAMENTO'
      Origin = 'CBAL_DT_LANCAMENTO'
    end
    object fdqryTB_PROD_CARGA_BALANCACBAL_DT_EMISSAO: TDateField
      DisplayLabel = 'Data Carga'
      FieldName = 'CBAL_DT_EMISSAO'
      Origin = 'CBAL_DT_EMISSAO'
    end
    object fdqryTB_PROD_CARGA_BALANCACBAL_CAMINHO_ARQUIVO: TStringField
      DisplayLabel = 'Caminho Arquivo'
      FieldName = 'CBAL_CAMINHO_ARQUIVO'
      Origin = 'CBAL_CAMINHO_ARQUIVO'
      Size = 500
    end
    object fdqryTB_PROD_CARGA_BALANCACBAL_MODELO_BALANCA: TStringField
      DisplayLabel = 'Modelo Balan'#231'a'
      FieldName = 'CBAL_MODELO_BALANCA'
      Origin = 'CBAL_MODELO_BALANCA'
      Size = 1
    end
  end
  object dsLISTA_PROD_CARGA_BALANCA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PROD_CARGA_BALANCA
    Left = 112
    Top = 192
  end
  object dsTB_PROD_CARGA_BALANCA: TDataSource
    DataSet = fdqryTB_PROD_CARGA_BALANCA
    Left = 288
    Top = 192
  end
  object ACBrCargaBal: TACBrCargaBal
    Modelo = modFilizola
    OnProgresso = ACBrCargaBalProgresso
    Left = 243
    Top = 48
  end
  object fdqryPRODUTO_BALANCA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCargaBalanca
    SQL.Strings = (
      'select '
      '    tb_produto.prd_id,'
      '    tb_produto.prd_descricao,'
      '    tb_produto.prd_preco_venda,'
      '    tb_produto.prd_dt_ini_prom,'
      '    tb_produto.prd_dt_fim_prom,'
      '    tb_produto.prd_valor_prom,'
      '    tb_produto.prd_un_venda,'
      '    tb_produto.prd_balanca_tecla,'
      '    tb_produto.prd_balanca_validade,'
      '    tb_produto.prd_balanca_tipo,'
      '    tb_produto.prd_balanca_codigo,'
      '    tb_produto_nutricional.prdn_empresa,'
      '    tb_produto_nutricional.prdn_produto,'
      '    tb_produto_nutricional.prdn_porcao_qtde,'
      '    tb_produto_nutricional.prdn_porcao_un,'
      '    tb_produto_nutricional.prdn_part_int,'
      '    tb_produto_nutricional.prdn_part_decimal,'
      '    tb_produto_nutricional.prdn_med_caseria,'
      '    tb_produto_nutricional.prdn_valor_energetico,'
      '    tb_produto_nutricional.prdn_carboidrato,'
      '    tb_produto_nutricional.prdn_proteina,'
      '    tb_produto_nutricional.prdn_gordura_total,'
      '    tb_produto_nutricional.prdn_gordura_saturada,'
      '    tb_produto_nutricional.prdn_gordura_trans,'
      '    tb_produto_nutricional.prdn_fibra,'
      '    tb_produto_nutricional.prdn_sodio,'
      '    tb_produto_nutricional.prdn_descricao,'
      '    tb_produto_nutricional.prdn_informacao_extra'
      'from tb_produto'
      
        '   left outer join tb_produto_nutricional on (tb_produto.prd_emp' +
        'resa = tb_produto_nutricional.prdn_empresa) and (tb_produto.prd_' +
        'id = tb_produto_nutricional.prdn_produto)'
      'where '
      '   ('
      '      (tb_produto.prd_empresa = :prd_empresa)'
      '   and '
      '      (tb_produto.prd_tipo_produto = '#39'B'#39')'
      '   and '
      '      (tb_produto.prd_status <> '#39'I'#39')'
      '   )')
    Left = 464
    Top = 128
    ParamData = <
      item
        Name = 'PRD_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPRODUTO_BALANCAPRD_ID: TIntegerField
      FieldName = 'PRD_ID'
      Origin = 'PRD_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPRODUTO_BALANCAPRD_DESCRICAO: TStringField
      FieldName = 'PRD_DESCRICAO'
      Origin = 'PRD_DESCRICAO'
      Size = 100
    end
    object fdqryPRODUTO_BALANCAPRD_PRECO_VENDA: TBCDField
      FieldName = 'PRD_PRECO_VENDA'
      Origin = 'PRD_PRECO_VENDA'
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRD_UN_VENDA: TStringField
      FieldName = 'PRD_UN_VENDA'
      Origin = 'PRD_UN_VENDA'
      Size = 3
    end
    object fdqryPRODUTO_BALANCAPRD_BALANCA_TECLA: TIntegerField
      FieldName = 'PRD_BALANCA_TECLA'
      Origin = 'PRD_BALANCA_TECLA'
    end
    object fdqryPRODUTO_BALANCAPRD_BALANCA_VALIDADE: TIntegerField
      FieldName = 'PRD_BALANCA_VALIDADE'
      Origin = 'PRD_BALANCA_VALIDADE'
    end
    object fdqryPRODUTO_BALANCAPRD_BALANCA_TIPO: TIntegerField
      FieldName = 'PRD_BALANCA_TIPO'
      Origin = 'PRD_BALANCA_TIPO'
    end
    object fdqryPRODUTO_BALANCAPRDN_EMPRESA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_EMPRESA'
      Origin = 'PRDN_EMPRESA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_PRODUTO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_PRODUTO'
      Origin = 'PRDN_PRODUTO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_PORCAO_QTDE: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_PORCAO_QTDE'
      Origin = 'PRDN_PORCAO_QTDE'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_PORCAO_UN: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_PORCAO_UN'
      Origin = 'PRDN_PORCAO_UN'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_PART_INT: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_PART_INT'
      Origin = 'PRDN_PART_INT'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_PART_DECIMAL: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_PART_DECIMAL'
      Origin = 'PRDN_PART_DECIMAL'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_MED_CASERIA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_MED_CASERIA'
      Origin = 'PRDN_MED_CASERIA'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_VALOR_ENERGETICO: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_VALOR_ENERGETICO'
      Origin = 'PRDN_VALOR_ENERGETICO'
      ProviderFlags = []
      ReadOnly = True
    end
    object fdqryPRODUTO_BALANCAPRDN_CARBOIDRATO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_CARBOIDRATO'
      Origin = 'PRDN_CARBOIDRATO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_PROTEINA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_PROTEINA'
      Origin = 'PRDN_PROTEINA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_GORDURA_TOTAL: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_GORDURA_TOTAL'
      Origin = 'PRDN_GORDURA_TOTAL'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_GORDURA_SATURADA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_GORDURA_SATURADA'
      Origin = 'PRDN_GORDURA_SATURADA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_GORDURA_TRANS: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_GORDURA_TRANS'
      Origin = 'PRDN_GORDURA_TRANS'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_FIBRA: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_FIBRA'
      Origin = 'PRDN_FIBRA'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_SODIO: TBCDField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_SODIO'
      Origin = 'PRDN_SODIO'
      ProviderFlags = []
      ReadOnly = True
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_DESCRICAO'
      Origin = 'PRDN_DESCRICAO'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryPRODUTO_BALANCAPRD_BALANCA_CODIGO: TIntegerField
      FieldName = 'PRD_BALANCA_CODIGO'
      Origin = 'PRD_BALANCA_CODIGO'
    end
    object fdqryPRODUTO_BALANCAPRD_DT_INI_PROM: TDateField
      FieldName = 'PRD_DT_INI_PROM'
      Origin = 'PRD_DT_INI_PROM'
    end
    object fdqryPRODUTO_BALANCAPRD_DT_FIM_PROM: TDateField
      FieldName = 'PRD_DT_FIM_PROM'
      Origin = 'PRD_DT_FIM_PROM'
    end
    object fdqryPRODUTO_BALANCAPRD_VALOR_PROM: TBCDField
      FieldName = 'PRD_VALOR_PROM'
      Origin = 'PRD_VALOR_PROM'
      Precision = 18
    end
    object fdqryPRODUTO_BALANCAPRDN_INFORMACAO_EXTRA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'PRDN_INFORMACAO_EXTRA'
      Origin = 'PRDN_INFORMACAO_EXTRA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2500
    end
  end
end
