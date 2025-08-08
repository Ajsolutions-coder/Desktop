object DMIntermediador: TDMIntermediador
  OldCreateOrder = False
  Height = 476
  Width = 831
  object fdtrnsIntermediador: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 56
    Top = 24
  end
  object fdqryLISTA_INTERMEDIADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIntermediador
    SQL.Strings = (
      'select '
      '    tb_Intermediador.int_status,'
      '    tb_Intermediador.int_id,'
      '    tb_Intermediador.int_cnpj_cpf,'
      '    tb_Intermediador.int_razao_social'
      'from tb_Intermediador'
      'where'
      '    (tb_Intermediador.int_status = '#39'A'#39')'
      'order by tb_Intermediador.int_razao_social')
    Left = 73
    Top = 120
    object fdqryLISTA_INTERMEDIADORINT_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'INT_STATUS'
      Origin = 'INT_STATUS'
      Size = 1
    end
    object fdqryLISTA_INTERMEDIADORINT_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'INT_ID'
      Origin = 'INT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_INTERMEDIADORINT_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'INT_CNPJ_CPF'
      Origin = 'INT_CNPJ_CPF'
      Size = 14
    end
    object fdqryLISTA_INTERMEDIADORINT_RAZAO_SOCIAL: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'INT_RAZAO_SOCIAL'
      Origin = 'INT_RAZAO_SOCIAL'
      Size = 255
    end
  end
  object fdqryTB_INTERMEDIADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIntermediador
    SQL.Strings = (
      'select '
      '    tb_Intermediador.int_empresa,'
      '    tb_Intermediador.int_id,'
      '    tb_Intermediador.int_cnpj_cpf,'
      '    tb_Intermediador.int_razao_social,'
      '    tb_Intermediador.int_status'
      'from tb_Intermediador'
      'where '
      '    (tb_Intermediador.int_id = :int_id)')
    Left = 220
    Top = 120
    ParamData = <
      item
        Name = 'INT_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_INTERMEDIADORINT_EMPRESA: TIntegerField
      FieldName = 'INT_EMPRESA'
      Origin = 'INT_EMPRESA'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_INTERMEDIADORINT_ID: TIntegerField
      FieldName = 'INT_ID'
      Origin = 'INT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_INTERMEDIADORINT_CNPJ_CPF: TStringField
      FieldName = 'INT_CNPJ_CPF'
      Origin = 'INT_CNPJ_CPF'
      Size = 14
    end
    object fdqryTB_INTERMEDIADORINT_RAZAO_SOCIAL: TStringField
      FieldName = 'INT_RAZAO_SOCIAL'
      Origin = 'INT_RAZAO_SOCIAL'
      Size = 255
    end
    object fdqryTB_INTERMEDIADORINT_STATUS: TStringField
      FieldName = 'INT_STATUS'
      Origin = 'INT_STATUS'
      Size = 1
    end
  end
  object dsLISTA_INTERMEDIADOR: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_INTERMEDIADOR
    Left = 73
    Top = 176
  end
  object dsTB_INTERMEDIADOR: TDataSource
    DataSet = fdqryTB_INTERMEDIADOR
    Left = 220
    Top = 176
  end
  object fdqryPESQUISA_INTERMEDIADOR: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsIntermediador
    SQL.Strings = (
      'select '
      '    tb_Intermediador.int_status,'
      '    tb_Intermediador.int_id,'
      '    tb_Intermediador.int_cnpj_cpf,'
      '    tb_Intermediador.int_razao_social'
      'from tb_Intermediador'
      'where'
      '   (tb_Intermediador.int_status = '#39'A'#39')'
      'order by tb_Intermediador.int_razao_social')
    Left = 378
    Top = 120
    object StringField1: TStringField
      DisplayLabel = 'Status'
      FieldName = 'INT_STATUS'
      Origin = 'INT_STATUS'
      Size = 1
    end
    object IntegerField1: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'INT_ID'
      Origin = 'INT_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object StringField2: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'INT_CNPJ_CPF'
      Origin = 'INT_CNPJ_CPF'
      Size = 14
    end
    object StringField3: TStringField
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'INT_RAZAO_SOCIAL'
      Origin = 'INT_RAZAO_SOCIAL'
      Size = 255
    end
  end
end
