object DMSpedPisCofinsPlanoContas: TDMSpedPisCofinsPlanoContas
  OldCreateOrder = False
  Height = 524
  Width = 870
  object fdtrnsPlanoContas: TFDTransaction
    Options.AutoStop = False
    Connection = DMBase.fdconBase
    Left = 96
    Top = 16
  end
  object fdqryLISTA_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select'
      '    tb_sped_pis_cofins_plano_contas.spcp_empresa,'
      '    tb_sped_pis_cofins_plano_contas.spcp_id,'
      '    tb_sped_pis_cofins_plano_contas.spcp_status,'
      '    tb_sped_pis_cofins_plano_contas.spcp_dt_alt,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_nat_cc,'
      '    tb_sped_pis_cofins_plano_contas.spcp_ind_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nivel,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nome_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta_ref,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cnpj_est'
      'from tb_sped_pis_cofins_plano_contas'
      'where '
      '   ('
      
        '      (tb_sped_pis_cofins_plano_contas.spcp_empresa = :spcp_empr' +
        'esa)'
      '   )'
      'order by tb_sped_pis_cofins_plano_contas.spcp_nome_cta')
    Left = 104
    Top = 64
    ParamData = <
      item
        Name = 'SPCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_PLANO_CONTASSPCP_EMPRESA: TIntegerField
      DisplayLabel = 'Empresa'
      FieldName = 'SPCP_EMPRESA'
      Origin = 'SPCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLANO_CONTASSPCP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SPCP_ID'
      Origin = 'SPCP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_PLANO_CONTASSPCP_DT_ALT: TDateField
      DisplayLabel = 'Dt. Altera'#231#227'o'
      FieldName = 'SPCP_DT_ALT'
      Origin = 'SPCP_DT_ALT'
    end
    object fdqryLISTA_PLANO_CONTASSPCP_COD_NAT_CC: TStringField
      DisplayLabel = 'C'#243'digo da natureza'
      FieldName = 'SPCP_COD_NAT_CC'
      Origin = 'SPCP_COD_NAT_CC'
      Size = 2
    end
    object fdqryLISTA_PLANO_CONTASSPCP_IND_CTA: TStringField
      DisplayLabel = 'Tipo de conta'
      FieldName = 'SPCP_IND_CTA'
      Origin = 'SPCP_IND_CTA'
      Size = 1
    end
    object fdqryLISTA_PLANO_CONTASSPCP_NIVEL: TStringField
      DisplayLabel = 'N'#237'vel da conta'
      FieldName = 'SPCP_NIVEL'
      Origin = 'SPCP_NIVEL'
      Size = 5
    end
    object fdqryLISTA_PLANO_CONTASSPCP_COD_CTA: TStringField
      DisplayLabel = 'C'#243'digo da conta'
      FieldName = 'SPCP_COD_CTA'
      Origin = 'SPCP_COD_CTA'
      Size = 255
    end
    object fdqryLISTA_PLANO_CONTASSPCP_NOME_CTA: TStringField
      DisplayLabel = 'Nome da conta'
      FieldName = 'SPCP_NOME_CTA'
      Origin = 'SPCP_NOME_CTA'
      Size = 60
    end
    object fdqryLISTA_PLANO_CONTASSPCP_COD_CTA_REF: TStringField
      DisplayLabel = 'C'#243'd. Referenciado'
      FieldName = 'SPCP_COD_CTA_REF'
      Origin = 'SPCP_COD_CTA_REF'
      Size = 60
    end
    object fdqryLISTA_PLANO_CONTASSPCP_CNPJ_EST: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'SPCP_CNPJ_EST'
      Origin = 'SPCP_CNPJ_EST'
      Size = 14
    end
    object fdqryLISTA_PLANO_CONTASSPCP_STATUS: TStringField
      FieldName = 'SPCP_STATUS'
      Origin = 'SPCP_STATUS'
      Size = 1
    end
  end
  object dsLISTA_PLANO_CONTAS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_PLANO_CONTAS
    Left = 104
    Top = 115
  end
  object dsTB_PLANO_CONTAS: TDataSource
    DataSet = fdqryTB_PLANO_CONTAS
    Left = 282
    Top = 115
  end
  object fdqryTB_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select'
      '    tb_sped_pis_cofins_plano_contas.spcp_empresa,'
      '    tb_sped_pis_cofins_plano_contas.spcp_id,'
      '    tb_sped_pis_cofins_plano_contas.spcp_status,'
      '    tb_sped_pis_cofins_plano_contas.spcp_dt_alt,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_nat_cc,'
      '    tb_sped_pis_cofins_plano_contas.spcp_ind_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nivel,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nome_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta_ref,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cnpj_est'
      'from tb_sped_pis_cofins_plano_contas'
      'where '
      '   ('
      
        '      (tb_sped_pis_cofins_plano_contas.spcp_empresa = :spcp_empr' +
        'esa)'
      '   and '
      '      (tb_sped_pis_cofins_plano_contas.spcp_id = :spcp_id)'
      '   )')
    Left = 282
    Top = 64
    ParamData = <
      item
        Name = 'SPCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'SPCP_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_PLANO_CONTASSPCP_EMPRESA: TIntegerField
      FieldName = 'SPCP_EMPRESA'
      Origin = 'SPCP_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PLANO_CONTASSPCP_ID: TIntegerField
      Alignment = taCenter
      FieldName = 'SPCP_ID'
      Origin = 'SPCP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_PLANO_CONTASSPCP_DT_ALT: TDateField
      Alignment = taCenter
      FieldName = 'SPCP_DT_ALT'
      Origin = 'SPCP_DT_ALT'
    end
    object fdqryTB_PLANO_CONTASSPCP_COD_NAT_CC: TStringField
      FieldName = 'SPCP_COD_NAT_CC'
      Origin = 'SPCP_COD_NAT_CC'
      Size = 2
    end
    object fdqryTB_PLANO_CONTASSPCP_IND_CTA: TStringField
      FieldName = 'SPCP_IND_CTA'
      Origin = 'SPCP_IND_CTA'
      Size = 1
    end
    object fdqryTB_PLANO_CONTASSPCP_NIVEL: TStringField
      Alignment = taCenter
      FieldName = 'SPCP_NIVEL'
      Origin = 'SPCP_NIVEL'
      Size = 5
    end
    object fdqryTB_PLANO_CONTASSPCP_COD_CTA: TStringField
      FieldName = 'SPCP_COD_CTA'
      Origin = 'SPCP_COD_CTA'
      Size = 255
    end
    object fdqryTB_PLANO_CONTASSPCP_NOME_CTA: TStringField
      FieldName = 'SPCP_NOME_CTA'
      Origin = 'SPCP_NOME_CTA'
      Size = 60
    end
    object fdqryTB_PLANO_CONTASSPCP_COD_CTA_REF: TStringField
      FieldName = 'SPCP_COD_CTA_REF'
      Origin = 'SPCP_COD_CTA_REF'
      Size = 60
    end
    object fdqryTB_PLANO_CONTASSPCP_CNPJ_EST: TStringField
      FieldName = 'SPCP_CNPJ_EST'
      Origin = 'SPCP_CNPJ_EST'
      Size = 14
    end
    object fdqryTB_PLANO_CONTASSPCP_STATUS: TStringField
      Alignment = taCenter
      FieldName = 'SPCP_STATUS'
      Origin = 'SPCP_STATUS'
      Size = 1
    end
  end
  object fdqryPESQUISA_PLANO_CONTAS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsPlanoContas
    SQL.Strings = (
      'select'
      '    tb_sped_pis_cofins_plano_contas.spcp_id,'
      '    tb_sped_pis_cofins_plano_contas.spcp_cod_cta,'
      '    tb_sped_pis_cofins_plano_contas.spcp_nome_cta'
      'from tb_sped_pis_cofins_plano_contas'
      'where '
      '   ('
      
        '      (tb_sped_pis_cofins_plano_contas.spcp_empresa = :spcp_empr' +
        'esa)'
      '   and'
      '      ((tb_sped_pis_cofins_plano_contas.spcp_status <> '#39'I'#39')'
      '   or'
      '      (tb_sped_pis_cofins_plano_contas.spcp_status is null))'
      '   )'
      'order by tb_sped_pis_cofins_plano_contas.spcp_nome_cta')
    Left = 444
    Top = 62
    ParamData = <
      item
        Name = 'SPCP_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryPESQUISA_PLANO_CONTASSPCP_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SPCP_ID'
      Origin = 'SPCP_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_PLANO_CONTASSPCP_COD_CTA: TStringField
      DisplayLabel = 'C'#243'digo Plano'
      FieldName = 'SPCP_COD_CTA'
      Origin = 'SPCP_COD_CTA'
    end
    object fdqryPESQUISA_PLANO_CONTASSPCP_NOME_CTA: TStringField
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'SPCP_NOME_CTA'
      Origin = 'SPCP_NOME_CTA'
      Size = 60
    end
  end
  object dsPESQUISA_PLANO_CONTAS: TDataSource
    DataSet = fdqryPESQUISA_PLANO_CONTAS
    Left = 444
    Top = 115
  end
end
