object DMAdmCartao: TDMAdmCartao
  OldCreateOrder = False
  Height = 431
  Width = 673
  object fdtrnsAdmCartao: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 48
    Top = 32
  end
  object fdqryLISTA_ADM_CARTAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAdmCartao
    SQL.Strings = (
      'select '
      '    tb_adm_cartao.admc_cnpj,'
      '    tb_adm_cartao.admc_razao_social,'
      '    tb_adm_cartao.admc_nome_fantasia,'
      '    tb_adm_cartao.admc_status'
      'from tb_adm_cartao'
      'order by tb_adm_cartao.admc_razao_social')
    Left = 80
    Top = 104
    object fdqryLISTA_ADM_CARTAOADMC_STATUS: TStringField
      FieldName = 'ADMC_STATUS'
      Origin = 'ADMC_STATUS'
      Size = 1
    end
    object fdqryLISTA_ADM_CARTAOADMC_CNPJ: TStringField
      FieldName = 'ADMC_CNPJ'
      Origin = 'ADMC_CNPJ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 18
    end
    object fdqryLISTA_ADM_CARTAOADMC_RAZAO_SOCIAL: TStringField
      FieldName = 'ADMC_RAZAO_SOCIAL'
      Origin = 'ADMC_RAZAO_SOCIAL'
      Required = True
      Size = 255
    end
    object fdqryLISTA_ADM_CARTAOADMC_NOME_FANTASIA: TStringField
      FieldName = 'ADMC_NOME_FANTASIA'
      Origin = 'ADMC_NOME_FANTASIA'
      Size = 80
    end
  end
  object fdqryTB_ADM_CARTAO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAdmCartao
    SQL.Strings = (
      'select '
      '    tb_adm_cartao.admc_cnpj,'
      '    tb_adm_cartao.admc_razao_social,'
      '    tb_adm_cartao.admc_nome_fantasia,'
      '    tb_adm_cartao.admc_status'
      'from tb_adm_cartao'
      'where '
      '   ('
      '      (tb_adm_cartao.admc_cnpj = :padmc_cnpj)'
      '   )')
    Left = 224
    Top = 104
    ParamData = <
      item
        Name = 'PADMC_CNPJ'
        DataType = ftString
        ParamType = ptInput
        Size = 18
      end>
    object fdqryTB_ADM_CARTAOADMC_CNPJ: TStringField
      FieldName = 'ADMC_CNPJ'
      Origin = 'ADMC_CNPJ'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 18
    end
    object fdqryTB_ADM_CARTAOADMC_RAZAO_SOCIAL: TStringField
      FieldName = 'ADMC_RAZAO_SOCIAL'
      Origin = 'ADMC_RAZAO_SOCIAL'
      Required = True
      Size = 255
    end
    object fdqryTB_ADM_CARTAOADMC_NOME_FANTASIA: TStringField
      FieldName = 'ADMC_NOME_FANTASIA'
      Origin = 'ADMC_NOME_FANTASIA'
      Size = 80
    end
    object fdqryTB_ADM_CARTAOADMC_STATUS: TStringField
      FieldName = 'ADMC_STATUS'
      Origin = 'ADMC_STATUS'
      Size = 1
    end
  end
  object dsLISTA_ADM_CARTAO: TDataSource
    DataSet = fdqryLISTA_ADM_CARTAO
    Left = 80
    Top = 154
  end
  object dsTB_ADM_CARTAO: TDataSource
    DataSet = fdqryTB_ADM_CARTAO
    Left = 224
    Top = 154
  end
end
