object DMEndereco: TDMEndereco
  OldCreateOrder = False
  Height = 427
  Width = 662
  object fdtrnsEndereco: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 40
    Top = 24
  end
  object fdqryTB_ENDERECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEndereco
    SQL.Strings = (
      'select '
      '    tb_endereco.end_id,'
      '    tb_endereco.end_empresa,'
      '    tb_endereco.end_cnpj,'
      '    tb_endereco.end_endereco,'
      '    tb_endereco.end_numero,'
      '    tb_endereco.end_complemento,'
      '    tb_endereco.end_bairro,'
      '    tb_endereco.end_cidade,'
      '    tb_endereco.end_cep'
      'from tb_endereco'
      'where '
      '   ('
      '      (tb_endereco.end_id = :end_id)'
      '   )')
    Left = 80
    Top = 104
    ParamData = <
      item
        Name = 'END_ID'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_ENDERECOEND_ID: TIntegerField
      FieldName = 'END_ID'
      Origin = 'END_ID'
      Required = True
    end
    object fdqryTB_ENDERECOEND_EMPRESA: TIntegerField
      FieldName = 'END_EMPRESA'
      Origin = 'END_EMPRESA'
    end
    object fdqryTB_ENDERECOEND_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'END_CNPJ'
      Origin = 'END_CNPJ'
      Size = 14
    end
    object fdqryTB_ENDERECOEND_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'END_ENDERECO'
      Origin = 'END_ENDERECO'
      Size = 100
    end
    object fdqryTB_ENDERECOEND_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'END_NUMERO'
      Origin = 'END_NUMERO'
      Size = 10
    end
    object fdqryTB_ENDERECOEND_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'END_COMPLEMENTO'
      Origin = 'END_COMPLEMENTO'
    end
    object fdqryTB_ENDERECOEND_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'END_BAIRRO'
      Origin = 'END_BAIRRO'
      Size = 50
    end
    object fdqryTB_ENDERECOEND_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'END_CIDADE'
      Origin = 'END_CIDADE'
    end
    object fdqryTB_ENDERECOEND_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'END_CEP'
      Origin = 'END_CEP'
      Size = 10
    end
  end
  object dsTB_ENDERECO: TDataSource
    DataSet = fdqryTB_ENDERECO
    Left = 80
    Top = 160
  end
  object fdqryPESQUISA_ENDERECO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsEndereco
    SQL.Strings = (
      'select '
      '    tb_endereco.end_id,'
      '    tb_endereco.end_empresa,'
      '    tb_endereco.end_cnpj,'
      '    tb_endereco.end_endereco,'
      '    tb_endereco.end_numero,'
      '    tb_endereco.end_complemento,'
      '    tb_endereco.end_bairro,'
      '    tb_endereco.end_cidade,'
      '    tb_endereco.end_cep,'
      '    tb_cidade.cid_nome,'
      '    tb_estado.est_sigla'
      'from tb_endereco'
      
        '   left outer join tb_cidade on (tb_endereco.end_cidade = tb_cid' +
        'ade.cid_id)'
      
        '   left outer join tb_estado on (tb_cidade.cid_estado = tb_estad' +
        'o.est_id)'
      'order by tb_endereco.end_id desc')
    Left = 240
    Top = 104
    object fdqryPESQUISA_ENDERECOEND_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'END_ID'
      Origin = 'END_ID'
      Required = True
    end
    object fdqryPESQUISA_ENDERECOEND_ENDERECO: TStringField
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'END_ENDERECO'
      Origin = 'END_ENDERECO'
      Size = 100
    end
    object fdqryPESQUISA_ENDERECOEND_NUMERO: TStringField
      DisplayLabel = 'N'#250'mero'
      FieldName = 'END_NUMERO'
      Origin = 'END_NUMERO'
      Size = 10
    end
    object fdqryPESQUISA_ENDERECOCID_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Cidade'
      FieldName = 'CID_NOME'
      Origin = 'CID_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
    object fdqryPESQUISA_ENDERECOEST_SIGLA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'EST_SIGLA'
      Origin = 'EST_SIGLA'
      ProviderFlags = []
      ReadOnly = True
      Size = 2
    end
    object fdqryPESQUISA_ENDERECOEND_BAIRRO: TStringField
      DisplayLabel = 'Bairro'
      FieldName = 'END_BAIRRO'
      Origin = 'END_BAIRRO'
      Size = 50
    end
    object fdqryPESQUISA_ENDERECOEND_COMPLEMENTO: TStringField
      DisplayLabel = 'Complemento'
      FieldName = 'END_COMPLEMENTO'
      Origin = 'END_COMPLEMENTO'
    end
    object fdqryPESQUISA_ENDERECOEND_CIDADE: TIntegerField
      DisplayLabel = 'Cidade'
      FieldName = 'END_CIDADE'
      Origin = 'END_CIDADE'
    end
    object fdqryPESQUISA_ENDERECOEND_CEP: TStringField
      DisplayLabel = 'CEP'
      FieldName = 'END_CEP'
      Origin = 'END_CEP'
      Size = 10
    end
    object fdqryPESQUISA_ENDERECOEND_CNPJ: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'END_CNPJ'
      Origin = 'END_CNPJ'
      Size = 14
    end
    object fdqryPESQUISA_ENDERECOEND_EMPRESA: TIntegerField
      FieldName = 'END_EMPRESA'
      Origin = 'END_EMPRESA'
      Visible = False
    end
  end
  object dsPESQUISA_ENDERECO: TDataSource
    DataSet = fdqryPESQUISA_ENDERECO
    Left = 240
    Top = 160
  end
end
