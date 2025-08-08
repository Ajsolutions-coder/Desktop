object DMBanco: TDMBanco
  OldCreateOrder = False
  Height = 293
  Width = 589
  object fdtrnsBanco: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_BANCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBanco
    SQL.Strings = (
      'select '
      '    tb_banco.bco_codigo_banco,'
      '    tb_banco.bco_nome_banco,'
      '    tb_banco.bco_nome_instituicao,'
      '    tb_banco.bco_site'
      'from tb_banco'
      'order by tb_banco.bco_codigo_banco')
    Left = 64
    Top = 120
    object fdqryLISTA_BANCOBCO_CODIGO_BANCO: TStringField
      DisplayLabel = 'C'#243'digo Banco'
      DisplayWidth = 13
      FieldName = 'BCO_CODIGO_BANCO'
      Origin = 'BCO_CODIGO_BANCO'
      Size = 10
    end
    object fdqryLISTA_BANCOBCO_NOME_BANCO: TStringField
      DisplayLabel = 'Nome'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryLISTA_BANCOBCO_NOME_INSTITUICAO: TStringField
      DisplayLabel = 'Nome Institui'#231#227'o'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_INSTITUICAO'
      Origin = 'BCO_NOME_INSTITUICAO'
      Size = 80
    end
  end
  object fdqryTB_BANCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBanco
    SQL.Strings = (
      'select '
      '    tb_banco.bco_codigo_banco,'
      '    tb_banco.bco_nome_banco,'
      '    tb_banco.bco_nome_instituicao,'
      '    tb_banco.bco_site,'
      '    tb_banco.bco_endereco,'
      '    tb_banco.bco_numero,'
      '    tb_banco.bco_complemento,'
      '    tb_banco.bco_bairro,'
      '    tb_banco.bco_cep,'
      '    tb_banco.bco_cidade,'
      '    tb_banco.bco_telefone,'
      '    tb_banco.bco_cnpj,'
      '    tb_banco.bco_ie'
      'from tb_banco'
      '    where (tb_banco.bco_codigo_banco = :bco_codigo_banco)')
    Left = 184
    Top = 120
    ParamData = <
      item
        Name = 'BCO_CODIGO_BANCO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end>
    object fdqryTB_BANCOBCO_CODIGO_BANCO: TStringField
      FieldName = 'BCO_CODIGO_BANCO'
      Origin = 'BCO_CODIGO_BANCO'
      Required = True
      Size = 10
    end
    object fdqryTB_BANCOBCO_NOME_BANCO: TStringField
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryTB_BANCOBCO_NOME_INSTITUICAO: TStringField
      FieldName = 'BCO_NOME_INSTITUICAO'
      Origin = 'BCO_NOME_INSTITUICAO'
      Size = 80
    end
    object fdqryTB_BANCOBCO_SITE: TStringField
      FieldName = 'BCO_SITE'
      Origin = 'BCO_SITE'
      Size = 80
    end
    object fdqryTB_BANCOBCO_ENDERECO: TStringField
      FieldName = 'BCO_ENDERECO'
      Origin = 'BCO_ENDERECO'
      Size = 80
    end
    object fdqryTB_BANCOBCO_NUMERO: TStringField
      FieldName = 'BCO_NUMERO'
      Origin = 'BCO_NUMERO'
      Size = 10
    end
    object fdqryTB_BANCOBCO_COMPLEMENTO: TStringField
      FieldName = 'BCO_COMPLEMENTO'
      Origin = 'BCO_COMPLEMENTO'
    end
    object fdqryTB_BANCOBCO_BAIRRO: TStringField
      FieldName = 'BCO_BAIRRO'
      Origin = 'BCO_BAIRRO'
      Size = 50
    end
    object fdqryTB_BANCOBCO_CEP: TStringField
      FieldName = 'BCO_CEP'
      Origin = 'BCO_CEP'
      Size = 10
    end
    object fdqryTB_BANCOBCO_CIDADE: TIntegerField
      FieldName = 'BCO_CIDADE'
      Origin = 'BCO_CIDADE'
    end
    object fdqryTB_BANCOBCO_TELEFONE: TStringField
      FieldName = 'BCO_TELEFONE'
      Origin = 'BCO_TELEFONE'
      Size = 16
    end
    object fdqryTB_BANCOBCO_CNPJ: TStringField
      FieldName = 'BCO_CNPJ'
      Origin = 'BCO_CNPJ'
      Size = 14
    end
    object fdqryTB_BANCOBCO_IE: TStringField
      FieldName = 'BCO_IE'
      Origin = 'BCO_IE'
      Size = 18
    end
  end
  object dsLISTA_BANCO: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_BANCO
    Left = 72
    Top = 176
  end
  object dsTB_BANCO: TDataSource
    DataSet = fdqryTB_BANCO
    Left = 184
    Top = 176
  end
  object fdqryPESQUISA_BANCO: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsBanco
    SQL.Strings = (
      'select '
      '    tb_banco.bco_codigo_banco,'
      '    tb_banco.bco_nome_banco,'
      '    tb_banco.bco_nome_instituicao,'
      '    tb_banco.bco_site'
      'from tb_banco'
      'order by tb_banco.bco_codigo_banco')
    Left = 312
    Top = 120
    object fdqryPESQUISA_BANCOBCO_CODIGO_BANCO: TStringField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'BCO_CODIGO_BANCO'
      Origin = 'BCO_CODIGO_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryPESQUISA_BANCOBCO_NOME_BANCO: TStringField
      DisplayLabel = 'Nome Banco'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      Size = 80
    end
    object fdqryPESQUISA_BANCOBCO_NOME_INSTITUICAO: TStringField
      DisplayLabel = 'Institui'#231#227'o'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_INSTITUICAO'
      Origin = 'BCO_NOME_INSTITUICAO'
      Size = 80
    end
  end
end
