object DMSoftHouse: TDMSoftHouse
  OldCreateOrder = False
  Height = 431
  Width = 740
  object fdtrnsSoftHouse: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 40
  end
  object fdqryLISTA_SOFTHOUSE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSoftHouse
    SQL.Strings = (
      'select '
      '    tb_ecf_soft_house.sft_id,'
      '    tb_ecf_soft_house.sft_razao_social'
      'from tb_ecf_soft_house'
      'where '
      '   ('
      '      (tb_ecf_soft_house.sft_empresa = :sft_empresa)'
      '   )'
      'order by tb_ecf_soft_house.sft_razao_social')
    Left = 64
    Top = 112
    ParamData = <
      item
        Name = 'SFT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_SOFTHOUSESFT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'SFT_ID'
      Origin = 'SFT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_SOFTHOUSESFT_RAZAO_SOCIAL: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'SFT_RAZAO_SOCIAL'
      Origin = 'SFT_RAZAO_SOCIAL'
      Size = 100
    end
  end
  object fdqryTB_SOFTHOUSE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSoftHouse
    SQL.Strings = (
      'select '
      '    tb_ecf_soft_house.sft_empresa,'
      '    tb_ecf_soft_house.sft_id,'
      '    tb_ecf_soft_house.sft_razao_social,'
      '    tb_ecf_soft_house.sft_fantasia,'
      '    tb_ecf_soft_house.sft_endereco,'
      '    tb_ecf_soft_house.sft_numero,'
      '    tb_ecf_soft_house.sft_complemento,'
      '    tb_ecf_soft_house.sft_bairro,'
      '    tb_ecf_soft_house.sft_cidade,'
      '    tb_ecf_soft_house.sft_cep,'
      '    tb_ecf_soft_house.sft_contato,'
      '    tb_ecf_soft_house.sft_cnpj,'
      '    tb_ecf_soft_house.sft_ie,'
      '    tb_ecf_soft_house.sft_im,'
      '    tb_ecf_soft_house.sft_telefone,'
      '    tb_ecf_soft_house.sft_email,'
      '    tb_ecf_soft_house.sft_paf_nome,'
      '    tb_ecf_soft_house.sft_paf_md5,'
      '    tb_ecf_soft_house.sft_paf_er,'
      '    tb_ecf_soft_house.sft_paf_numero_laudo,'
      '    tb_ecf_soft_house.sft_paf_versao_er,'
      '    tb_ecf_soft_house.sft_paf_nome_exe,'
      '    tb_ecf_soft_house.sft_paf_versao_exe,'
      '    tb_ecf_soft_house.sft_paf_linguagem,'
      '    tb_ecf_soft_house.sft_paf_banco_dados,'
      '    tb_ecf_soft_house.sft_paf_so'
      'from tb_ecf_soft_house'
      'where '
      '   ('
      '      (tb_ecf_soft_house.sft_empresa = :sft_empresa)'
      '   and '
      '      (tb_ecf_soft_house.sft_id = :sft_id)'
      '   )')
    Left = 224
    Top = 112
    ParamData = <
      item
        Name = 'SFT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SFT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_SOFTHOUSESFT_EMPRESA: TIntegerField
      FieldName = 'SFT_EMPRESA'
      Origin = 'SFT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SOFTHOUSESFT_ID: TIntegerField
      FieldName = 'SFT_ID'
      Origin = 'SFT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_SOFTHOUSESFT_RAZAO_SOCIAL: TStringField
      FieldName = 'SFT_RAZAO_SOCIAL'
      Origin = 'SFT_RAZAO_SOCIAL'
      Size = 100
    end
    object fdqryTB_SOFTHOUSESFT_FANTASIA: TStringField
      FieldName = 'SFT_FANTASIA'
      Origin = 'SFT_FANTASIA'
      Size = 100
    end
    object fdqryTB_SOFTHOUSESFT_ENDERECO: TStringField
      FieldName = 'SFT_ENDERECO'
      Origin = 'SFT_ENDERECO'
      Size = 100
    end
    object fdqryTB_SOFTHOUSESFT_NUMERO: TStringField
      FieldName = 'SFT_NUMERO'
      Origin = 'SFT_NUMERO'
      Size = 10
    end
    object fdqryTB_SOFTHOUSESFT_COMPLEMENTO: TStringField
      FieldName = 'SFT_COMPLEMENTO'
      Origin = 'SFT_COMPLEMENTO'
    end
    object fdqryTB_SOFTHOUSESFT_BAIRRO: TStringField
      FieldName = 'SFT_BAIRRO'
      Origin = 'SFT_BAIRRO'
      Size = 50
    end
    object fdqryTB_SOFTHOUSESFT_CIDADE: TIntegerField
      FieldName = 'SFT_CIDADE'
      Origin = 'SFT_CIDADE'
    end
    object fdqryTB_SOFTHOUSESFT_CEP: TStringField
      FieldName = 'SFT_CEP'
      Origin = 'SFT_CEP'
      Size = 10
    end
    object fdqryTB_SOFTHOUSESFT_CONTATO: TStringField
      FieldName = 'SFT_CONTATO'
      Origin = 'SFT_CONTATO'
      Size = 50
    end
    object fdqryTB_SOFTHOUSESFT_CNPJ: TStringField
      FieldName = 'SFT_CNPJ'
      Origin = 'SFT_CNPJ'
      Size = 14
    end
    object fdqryTB_SOFTHOUSESFT_IE: TStringField
      FieldName = 'SFT_IE'
      Origin = 'SFT_IE'
      Size = 18
    end
    object fdqryTB_SOFTHOUSESFT_IM: TStringField
      FieldName = 'SFT_IM'
      Origin = 'SFT_IM'
      Size = 15
    end
    object fdqryTB_SOFTHOUSESFT_TELEFONE: TStringField
      FieldName = 'SFT_TELEFONE'
      Origin = 'SFT_TELEFONE'
      Size = 12
    end
    object fdqryTB_SOFTHOUSESFT_EMAIL: TStringField
      FieldName = 'SFT_EMAIL'
      Origin = 'SFT_EMAIL'
      Size = 100
    end
    object fdqryTB_SOFTHOUSESFT_PAF_NOME: TStringField
      FieldName = 'SFT_PAF_NOME'
      Origin = 'SFT_PAF_NOME'
      Size = 50
    end
    object fdqryTB_SOFTHOUSESFT_PAF_MD5: TStringField
      FieldName = 'SFT_PAF_MD5'
      Origin = 'SFT_PAF_MD5'
      Size = 50
    end
    object fdqryTB_SOFTHOUSESFT_PAF_ER: TStringField
      FieldName = 'SFT_PAF_ER'
      Origin = 'SFT_PAF_ER'
      Size = 50
    end
    object fdqryTB_SOFTHOUSESFT_PAF_NUMERO_LAUDO: TStringField
      FieldName = 'SFT_PAF_NUMERO_LAUDO'
      Origin = 'SFT_PAF_NUMERO_LAUDO'
      Size = 50
    end
    object fdqryTB_SOFTHOUSESFT_PAF_VERSAO_ER: TStringField
      FieldName = 'SFT_PAF_VERSAO_ER'
      Origin = 'SFT_PAF_VERSAO_ER'
      Size = 10
    end
    object fdqryTB_SOFTHOUSESFT_PAF_NOME_EXE: TStringField
      FieldName = 'SFT_PAF_NOME_EXE'
      Origin = 'SFT_PAF_NOME_EXE'
    end
    object fdqryTB_SOFTHOUSESFT_PAF_VERSAO_EXE: TStringField
      FieldName = 'SFT_PAF_VERSAO_EXE'
      Origin = 'SFT_PAF_VERSAO_EXE'
    end
    object fdqryTB_SOFTHOUSESFT_PAF_LINGUAGEM: TStringField
      FieldName = 'SFT_PAF_LINGUAGEM'
      Origin = 'SFT_PAF_LINGUAGEM'
      Size = 30
    end
    object fdqryTB_SOFTHOUSESFT_PAF_BANCO_DADOS: TStringField
      FieldName = 'SFT_PAF_BANCO_DADOS'
      Origin = 'SFT_PAF_BANCO_DADOS'
      Size = 30
    end
    object fdqryTB_SOFTHOUSESFT_PAF_SO: TStringField
      FieldName = 'SFT_PAF_SO'
      Origin = 'SFT_PAF_SO'
      Size = 30
    end
  end
  object dsLISTA_SOFTHOUSE: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_SOFTHOUSE
    Left = 64
    Top = 168
  end
  object dsTB_SOFTHOUSE: TDataSource
    DataSet = fdqryTB_SOFTHOUSE
    Left = 224
    Top = 168
  end
  object fdqryPESQUISA_SOFT_HOUSE: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsSoftHouse
    SQL.Strings = (
      'select '
      '    tb_ecf_soft_house.sft_empresa,'
      '    tb_ecf_soft_house.sft_id,'
      '    tb_ecf_soft_house.sft_razao_social,'
      '    tb_ecf_soft_house.sft_fantasia,'
      '    tb_ecf_soft_house.sft_endereco,'
      '    tb_ecf_soft_house.sft_numero,'
      '    tb_ecf_soft_house.sft_complemento,'
      '    tb_ecf_soft_house.sft_bairro,'
      '    tb_ecf_soft_house.sft_cidade,'
      '    tb_ecf_soft_house.sft_cep,'
      '    tb_ecf_soft_house.sft_contato,'
      '    tb_ecf_soft_house.sft_cnpj,'
      '    tb_ecf_soft_house.sft_ie,'
      '    tb_ecf_soft_house.sft_im,'
      '    tb_ecf_soft_house.sft_telefone,'
      '    tb_ecf_soft_house.sft_email,'
      '    tb_ecf_soft_house.sft_paf_nome,'
      '    tb_ecf_soft_house.sft_paf_md5,'
      '    tb_ecf_soft_house.sft_paf_er,'
      '    tb_ecf_soft_house.sft_paf_numero_laudo,'
      '    tb_ecf_soft_house.sft_paf_versao_er,'
      '    tb_ecf_soft_house.sft_paf_nome_exe,'
      '    tb_ecf_soft_house.sft_paf_versao_exe,'
      '    tb_ecf_soft_house.sft_paf_linguagem,'
      '    tb_ecf_soft_house.sft_paf_banco_dados,'
      '    tb_ecf_soft_house.sft_paf_so,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_ecf_soft_house'
      
        '   left outer join tb_cidade on (tb_ecf_soft_house.sft_cidade = ' +
        'tb_cidade.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'where '
      '   ('
      '      (tb_ecf_soft_house.sft_empresa = :sft_empresa)'
      '   and '
      '      (tb_ecf_soft_house.sft_id = :sft_id)'
      '   )')
    Left = 384
    Top = 112
    ParamData = <
      item
        Name = 'SFT_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'SFT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryPESQUISA_SOFT_HOUSESFT_EMPRESA: TIntegerField
      FieldName = 'SFT_EMPRESA'
      Origin = 'SFT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_ID: TIntegerField
      FieldName = 'SFT_ID'
      Origin = 'SFT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_RAZAO_SOCIAL: TStringField
      FieldName = 'SFT_RAZAO_SOCIAL'
      Origin = 'SFT_RAZAO_SOCIAL'
      Size = 100
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_FANTASIA: TStringField
      FieldName = 'SFT_FANTASIA'
      Origin = 'SFT_FANTASIA'
      Size = 100
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_ENDERECO: TStringField
      FieldName = 'SFT_ENDERECO'
      Origin = 'SFT_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_NUMERO: TStringField
      FieldName = 'SFT_NUMERO'
      Origin = 'SFT_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_COMPLEMENTO: TStringField
      FieldName = 'SFT_COMPLEMENTO'
      Origin = 'SFT_COMPLEMENTO'
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_BAIRRO: TStringField
      FieldName = 'SFT_BAIRRO'
      Origin = 'SFT_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_CIDADE: TIntegerField
      FieldName = 'SFT_CIDADE'
      Origin = 'SFT_CIDADE'
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_CEP: TStringField
      FieldName = 'SFT_CEP'
      Origin = 'SFT_CEP'
      Size = 10
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_CONTATO: TStringField
      FieldName = 'SFT_CONTATO'
      Origin = 'SFT_CONTATO'
      Size = 50
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_CNPJ: TStringField
      FieldName = 'SFT_CNPJ'
      Origin = 'SFT_CNPJ'
      Size = 14
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_IE: TStringField
      FieldName = 'SFT_IE'
      Origin = 'SFT_IE'
      Size = 18
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_IM: TStringField
      FieldName = 'SFT_IM'
      Origin = 'SFT_IM'
      Size = 15
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_TELEFONE: TStringField
      FieldName = 'SFT_TELEFONE'
      Origin = 'SFT_TELEFONE'
      Size = 12
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_EMAIL: TStringField
      FieldName = 'SFT_EMAIL'
      Origin = 'SFT_EMAIL'
      Size = 100
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME: TStringField
      FieldName = 'SFT_PAF_NOME'
      Origin = 'SFT_PAF_NOME'
      Size = 50
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_MD5: TStringField
      FieldName = 'SFT_PAF_MD5'
      Origin = 'SFT_PAF_MD5'
      Size = 50
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_ER: TStringField
      FieldName = 'SFT_PAF_ER'
      Origin = 'SFT_PAF_ER'
      Size = 50
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_NUMERO_LAUDO: TStringField
      FieldName = 'SFT_PAF_NUMERO_LAUDO'
      Origin = 'SFT_PAF_NUMERO_LAUDO'
      Size = 50
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_ER: TStringField
      FieldName = 'SFT_PAF_VERSAO_ER'
      Origin = 'SFT_PAF_VERSAO_ER'
      Size = 10
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_NOME_EXE: TStringField
      FieldName = 'SFT_PAF_NOME_EXE'
      Origin = 'SFT_PAF_NOME_EXE'
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_VERSAO_EXE: TStringField
      FieldName = 'SFT_PAF_VERSAO_EXE'
      Origin = 'SFT_PAF_VERSAO_EXE'
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_LINGUAGEM: TStringField
      FieldName = 'SFT_PAF_LINGUAGEM'
      Origin = 'SFT_PAF_LINGUAGEM'
      Size = 30
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_BANCO_DADOS: TStringField
      FieldName = 'SFT_PAF_BANCO_DADOS'
      Origin = 'SFT_PAF_BANCO_DADOS'
      Size = 30
    end
    object fdqryPESQUISA_SOFT_HOUSESFT_PAF_SO: TStringField
      FieldName = 'SFT_PAF_SO'
      Origin = 'SFT_PAF_SO'
      Size = 30
    end
    object fdqryPESQUISA_SOFT_HOUSECID_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_SOFT_HOUSEEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
  end
  object dsPESQUISA_SOFT_HOUSE: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISA_SOFT_HOUSE
    Left = 384
    Top = 176
  end
end
