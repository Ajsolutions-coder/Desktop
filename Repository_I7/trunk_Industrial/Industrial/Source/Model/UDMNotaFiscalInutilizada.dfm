object DMNotaFiscalinutilizada: TDMNotaFiscalinutilizada
  OldCreateOrder = False
  Height = 374
  Width = 565
  object fdtrnsctnNotaInutizada: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 64
    Top = 40
  end
  object fdqryLISTA_NOTA_FISCAL_NFE_INUT: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsctnNotaInutizada
    SQL.Strings = (
      'select '
      '    tb_nota_fiscal_nfe_inut.nfein_empresa,'
      '    tb_nota_fiscal_nfe_inut.nfein_id,'
      '    tb_nota_fiscal_nfe_inut.nfein_modelo,'
      '    tb_nota_fiscal_nfe_inut.nfein_serie,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_inicial,'
      '    tb_nota_fiscal_nfe_inut.nfein_nr_final,'
      '    tb_nota_fiscal_nfe_inut.nfein_ano,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_inutilizacao,'
      '    tb_nota_fiscal_nfe_inut.nfein_dt_lancamento,'
      '    tb_nota_fiscal_nfe_inut.nfein_justificativa,'
      '    tb_nota_fiscal_nfe_inut.nfein_usuario'
      'from tb_nota_fiscal_nfe_inut'
      'where '
      '   ('
      '      (tb_nota_fiscal_nfe_inut.nfein_empresa = nfein_empresa)'
      '   )'
      'order by tb_nota_fiscal_nfe_inut.nfein_id desc')
    Left = 245
    Top = 80
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_EMPRESA: TIntegerField
      FieldName = 'NFEIN_EMPRESA'
      Origin = 'NFEIN_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ID: TIntegerField
      DisplayLabel = 'Seq.'
      FieldName = 'NFEIN_ID'
      Origin = 'NFEIN_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_MODELO: TStringField
      DisplayLabel = 'Modelo'
      FieldName = 'NFEIN_MODELO'
      Origin = 'NFEIN_MODELO'
      Size = 2
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_SERIE: TIntegerField
      DisplayLabel = 'S'#233'rie'
      FieldName = 'NFEIN_SERIE'
      Origin = 'NFEIN_SERIE'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_INICIAL: TIntegerField
      DisplayLabel = 'Inicial'
      FieldName = 'NFEIN_NR_INICIAL'
      Origin = 'NFEIN_NR_INICIAL'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_NR_FINAL: TIntegerField
      DisplayLabel = 'Final'
      FieldName = 'NFEIN_NR_FINAL'
      Origin = 'NFEIN_NR_FINAL'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_ANO: TIntegerField
      DisplayLabel = 'Ano'
      FieldName = 'NFEIN_ANO'
      Origin = 'NFEIN_ANO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_INUTILIZACAO: TDateField
      DisplayLabel = 'Data Inutiliza'#231#227'o'
      FieldName = 'NFEIN_DT_INUTILIZACAO'
      Origin = 'NFEIN_DT_INUTILIZACAO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_DT_LANCAMENTO: TSQLTimeStampField
      DisplayLabel = 'Data e Hora Lan'#231'amento'
      FieldName = 'NFEIN_DT_LANCAMENTO'
      Origin = 'NFEIN_DT_LANCAMENTO'
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_JUSTIFICATIVA: TStringField
      DisplayLabel = 'Justificativa'
      FieldName = 'NFEIN_JUSTIFICATIVA'
      Origin = 'NFEIN_JUSTIFICATIVA'
      Size = 100
    end
    object fdqryLISTA_NOTA_FISCAL_NFE_INUTNFEIN_USUARIO: TIntegerField
      DisplayLabel = 'Usu'#225'rio'
      FieldName = 'NFEIN_USUARIO'
      Origin = 'NFEIN_USUARIO'
    end
  end
  object dsLISTA_NOTA_FISCAL_NFE_INUT: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_NOTA_FISCAL_NFE_INUT
    Left = 248
    Top = 144
  end
end
