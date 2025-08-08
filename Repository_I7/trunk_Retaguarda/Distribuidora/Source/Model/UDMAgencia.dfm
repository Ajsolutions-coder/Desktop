object DMAgencia: TDMAgencia
  OldCreateOrder = False
  Height = 297
  Width = 492
  object fdtrnsAgencia: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 32
  end
  object fdqryLISTA_AGENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgencia
    SQL.Strings = (
      ' select '
      '    tb_banco_agencia.bca_codigo_banco,'
      '    tb_banco_agencia.bca_codigo_agencia,'
      '    tb_banco_agencia.bca_nome_agencia,'
      '    tb_banco_agencia.bca_endereco,'
      '    tb_banco_agencia.bca_numero,'
      '    tb_banco_agencia.bca_complemento,'
      '    tb_banco_agencia.bca_bairro,'
      '    tb_banco_agencia.bca_cep,'
      '    tb_banco_agencia.bca_cidade,'
      '    tb_banco_agencia.bca_telefone,'
      '    tb_banco_agencia.bca_data_inicio,'
      '    tb_banco_agencia.bca_gerente,'
      '    tb_banco.bco_nome_banco'
      'from tb_banco_agencia'
      
        '   left outer join tb_banco on (tb_banco_agencia.bca_codigo_banc' +
        'o = tb_banco.bco_codigo_banco)'
      
        'order by tb_banco_agencia.bca_codigo_banco, tb_banco_agencia.bca' +
        '_codigo_agencia')
    Left = 56
    Top = 112
    object fdqryLISTA_AGENCIABCA_CODIGO_BANCO: TStringField
      DisplayLabel = 'C'#243'digo Banco'
      FieldName = 'BCA_CODIGO_BANCO'
      Origin = 'BCA_CODIGO_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryLISTA_AGENCIABCA_CODIGO_AGENCIA: TStringField
      DisplayLabel = 'N'#250'mero Ag'#234'ncia'
      FieldName = 'BCA_CODIGO_AGENCIA'
      Origin = 'BCA_CODIGO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryLISTA_AGENCIABCA_NOME_AGENCIA: TStringField
      DisplayLabel = 'Nome Ag'#234'ncia'
      FieldName = 'BCA_NOME_AGENCIA'
      Origin = 'BCA_NOME_AGENCIA'
      Size = 80
    end
    object fdqryLISTA_AGENCIABCA_ENDERECO: TStringField
      FieldName = 'BCA_ENDERECO'
      Origin = 'BCA_ENDERECO'
      Size = 80
    end
    object fdqryLISTA_AGENCIABCA_NUMERO: TStringField
      FieldName = 'BCA_NUMERO'
      Origin = 'BCA_NUMERO'
      Size = 10
    end
    object fdqryLISTA_AGENCIABCA_COMPLEMENTO: TStringField
      FieldName = 'BCA_COMPLEMENTO'
      Origin = 'BCA_COMPLEMENTO'
    end
    object fdqryLISTA_AGENCIABCA_BAIRRO: TStringField
      FieldName = 'BCA_BAIRRO'
      Origin = 'BCA_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_AGENCIABCA_CEP: TStringField
      FieldName = 'BCA_CEP'
      Origin = 'BCA_CEP'
      Size = 10
    end
    object fdqryLISTA_AGENCIABCA_CIDADE: TIntegerField
      FieldName = 'BCA_CIDADE'
      Origin = 'BCA_CIDADE'
    end
    object fdqryLISTA_AGENCIABCA_TELEFONE: TStringField
      FieldName = 'BCA_TELEFONE'
      Origin = 'BCA_TELEFONE'
      Size = 16
    end
    object fdqryLISTA_AGENCIABCA_DATA_INICIO: TDateField
      DisplayLabel = 'Data Inicio'
      FieldName = 'BCA_DATA_INICIO'
      Origin = 'BCA_DATA_INICIO'
    end
    object fdqryLISTA_AGENCIABCA_GERENTE: TStringField
      DisplayLabel = 'Gerente'
      FieldName = 'BCA_GERENTE'
      Origin = 'BCA_GERENTE'
      Size = 80
    end
    object fdqryLISTA_AGENCIABCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object fdqryTB_AGENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgencia
    SQL.Strings = (
      'select '
      '    tb_banco_agencia.bca_codigo_banco,'
      '    tb_banco_agencia.bca_codigo_agencia,'
      '    tb_banco_agencia.bca_nome_agencia,'
      '    tb_banco_agencia.bca_endereco,'
      '    tb_banco_agencia.bca_numero,'
      '    tb_banco_agencia.bca_complemento,'
      '    tb_banco_agencia.bca_bairro,'
      '    tb_banco_agencia.bca_cep,'
      '    tb_banco_agencia.bca_cidade,'
      '    tb_banco_agencia.bca_telefone,'
      '    tb_banco_agencia.bca_data_inicio,'
      '    tb_banco_agencia.bca_gerente,'
      '    tb_banco_agencia.bca_cnpj,'
      '    tb_banco_agencia.bca_ie'
      'from tb_banco_agencia'
      'where '
      '   ('
      '      (tb_banco_agencia.bca_codigo_banco = :bca_codigo_banco)'
      '   and '
      
        '      (tb_banco_agencia.bca_codigo_agencia = :bca_codigo_agencia' +
        ')'
      '   )')
    Left = 208
    Top = 120
    ParamData = <
      item
        Name = 'BCA_CODIGO_BANCO'
        DataType = ftString
        ParamType = ptInput
        Size = 10
        Value = Null
      end
      item
        Name = 'BCA_CODIGO_AGENCIA'
        DataType = ftString
        ParamType = ptInput
        Size = 15
      end>
    object fdqryTB_AGENCIABCA_CODIGO_BANCO: TStringField
      FieldName = 'BCA_CODIGO_BANCO'
      Origin = 'BCA_CODIGO_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryTB_AGENCIABCA_CODIGO_AGENCIA: TStringField
      FieldName = 'BCA_CODIGO_AGENCIA'
      Origin = 'BCA_CODIGO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryTB_AGENCIABCA_NOME_AGENCIA: TStringField
      FieldName = 'BCA_NOME_AGENCIA'
      Origin = 'BCA_NOME_AGENCIA'
      Size = 80
    end
    object fdqryTB_AGENCIABCA_ENDERECO: TStringField
      FieldName = 'BCA_ENDERECO'
      Origin = 'BCA_ENDERECO'
      Size = 80
    end
    object fdqryTB_AGENCIABCA_NUMERO: TStringField
      FieldName = 'BCA_NUMERO'
      Origin = 'BCA_NUMERO'
      Size = 10
    end
    object fdqryTB_AGENCIABCA_COMPLEMENTO: TStringField
      FieldName = 'BCA_COMPLEMENTO'
      Origin = 'BCA_COMPLEMENTO'
    end
    object fdqryTB_AGENCIABCA_BAIRRO: TStringField
      FieldName = 'BCA_BAIRRO'
      Origin = 'BCA_BAIRRO'
      Size = 50
    end
    object fdqryTB_AGENCIABCA_CEP: TStringField
      FieldName = 'BCA_CEP'
      Origin = 'BCA_CEP'
      EditMask = '00000\-999;0;_'
      Size = 10
    end
    object fdqryTB_AGENCIABCA_CIDADE: TIntegerField
      FieldName = 'BCA_CIDADE'
      Origin = 'BCA_CIDADE'
    end
    object fdqryTB_AGENCIABCA_TELEFONE: TStringField
      FieldName = 'BCA_TELEFONE'
      Origin = 'BCA_TELEFONE'
      EditMask = '!\(99\)0000-0000;0;_'
      Size = 16
    end
    object fdqryTB_AGENCIABCA_DATA_INICIO: TDateField
      FieldName = 'BCA_DATA_INICIO'
      Origin = 'BCA_DATA_INICIO'
    end
    object fdqryTB_AGENCIABCA_GERENTE: TStringField
      FieldName = 'BCA_GERENTE'
      Origin = 'BCA_GERENTE'
      Size = 80
    end
    object fdqryTB_AGENCIABCA_CNPJ: TStringField
      FieldName = 'BCA_CNPJ'
      Origin = 'BCA_CNPJ'
      Size = 14
    end
    object fdqryTB_AGENCIABCA_IE: TStringField
      FieldName = 'BCA_IE'
      Origin = 'BCA_IE'
      Size = 18
    end
  end
  object dsLISTA_AGENCIA: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_AGENCIA
    Left = 56
    Top = 184
  end
  object dsTB_AGENCIA: TDataSource
    DataSet = fdqryTB_AGENCIA
    Left = 208
    Top = 184
  end
  object fdqryPESQUISAR_AGENCIA: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAgencia
    SQL.Strings = (
      ' select '
      '    tb_banco_agencia.bca_codigo_banco,'
      '    tb_banco_agencia.bca_codigo_agencia,'
      '    tb_banco_agencia.bca_nome_agencia,'
      '    tb_banco.bco_nome_banco'
      'from tb_banco_agencia'
      
        '   left outer join tb_banco on (tb_banco_agencia.bca_codigo_banc' +
        'o = tb_banco.bco_codigo_banco)'
      'order by tb_banco_agencia.bca_codigo_agencia')
    Left = 360
    Top = 104
    object fdqryPESQUISAR_AGENCIABCA_CODIGO_AGENCIA: TStringField
      DisplayLabel = 'C'#243'digo Ag'#234'ncia'
      FieldName = 'BCA_CODIGO_AGENCIA'
      Origin = 'BCA_CODIGO_AGENCIA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 15
    end
    object fdqryPESQUISAR_AGENCIABCA_NOME_AGENCIA: TStringField
      DisplayLabel = 'Nome Ag'#234'ncia'
      DisplayWidth = 40
      FieldName = 'BCA_NOME_AGENCIA'
      Origin = 'BCA_NOME_AGENCIA'
      Size = 80
    end
    object fdqryPESQUISAR_AGENCIABCA_CODIGO_BANCO: TStringField
      DisplayLabel = 'C'#243'digo Banco'
      DisplayWidth = 15
      FieldName = 'BCA_CODIGO_BANCO'
      Origin = 'BCA_CODIGO_BANCO'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 10
    end
    object fdqryPESQUISAR_AGENCIABCO_NOME_BANCO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Banco'
      DisplayWidth = 40
      FieldName = 'BCO_NOME_BANCO'
      Origin = 'BCO_NOME_BANCO'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsPESQUISAR_AGENCIA: TDataSource
    AutoEdit = False
    DataSet = fdqryPESQUISAR_AGENCIA
    Left = 360
    Top = 176
  end
end
