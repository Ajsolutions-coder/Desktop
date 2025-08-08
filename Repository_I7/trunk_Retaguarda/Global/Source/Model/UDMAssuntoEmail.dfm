object DMAssuntoEmail: TDMAssuntoEmail
  Height = 360
  Width = 415
  object fdtrnsAssuntoEmail: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = DMBase.fdconBase
    Left = 64
    Top = 24
  end
  object fdqryLISTA_ASSUNTO_EMAIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAssuntoEmail
    SQL.Strings = (
      'select '
      '    tb_assunto_email.*'
      'from tb_assunto_email'
      'order by tb_assunto_email.mail_assunto')
    Left = 104
    Top = 104
    object fdqryLISTA_ASSUNTO_EMAILMAIL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MAIL_ID'
      Origin = 'MAIL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ASSUNTO_EMAILMAIL_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'MAIL_ASSUNTO'
      Origin = 'MAIL_ASSUNTO'
      Size = 200
    end
    object fdqryLISTA_ASSUNTO_EMAILMAIL_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'MAIL_MENSAGEM'
      Origin = 'MAIL_MENSAGEM'
      Size = 5000
    end
    object fdqryLISTA_ASSUNTO_EMAILMAIL_TABELA: TStringField
      DisplayLabel = 'Tabela'
      FieldName = 'MAIL_TABELA'
      Origin = 'MAIL_TABELA'
      Size = 50
    end
    object fdqryLISTA_ASSUNTO_EMAILMAIL_TABELA_DESC: TStringField
      DisplayLabel = 'Tela'
      FieldName = 'MAIL_TABELA_DESC'
      Origin = 'MAIL_TABELA_DESC'
      Size = 50
    end
    object fdqryLISTA_ASSUNTO_EMAILMAIL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MAIL_STATUS'
      Origin = 'MAIL_STATUS'
      Size = 1
    end
  end
  object dsLISTA_ASSUNTO_EMAIL: TDataSource
    DataSet = fdqryLISTA_ASSUNTO_EMAIL
    Left = 104
    Top = 152
  end
  object fdqryPESQUISA_ASSUNTO_EMAIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAssuntoEmail
    SQL.Strings = (
      'select '
      '    tb_assunto_email.*'
      'from tb_assunto_email'
      'where'
      'tb_assunto_email.mail_status = '#39'A'#39
      'and'
      '(tb_assunto_email.mail_tabela = :mail_tabela or '
      ' coalesce(tb_assunto_email.mail_tabela, '#39#39') = '#39#39') ')
    Left = 280
    Top = 104
    ParamData = <
      item
        Name = 'MAIL_TABELA'
        DataType = ftString
        ParamType = ptInput
        Size = 50
        Value = Null
      end>
    object fdqryPESQUISA_ASSUNTO_EMAILMAIL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MAIL_ID'
      Origin = 'MAIL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryPESQUISA_ASSUNTO_EMAILMAIL_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'MAIL_ASSUNTO'
      Origin = 'MAIL_ASSUNTO'
      Size = 200
    end
    object fdqryPESQUISA_ASSUNTO_EMAILMAIL_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'MAIL_MENSAGEM'
      Origin = 'MAIL_MENSAGEM'
      Size = 5000
    end
    object fdqryPESQUISA_ASSUNTO_EMAILMAIL_TABELA: TStringField
      DisplayLabel = 'Tabela'
      FieldName = 'MAIL_TABELA'
      Origin = 'MAIL_TABELA'
      Size = 50
    end
    object fdqryPESQUISA_ASSUNTO_EMAILMAIL_TABELA_DESC: TStringField
      DisplayLabel = 'Tela'
      FieldName = 'MAIL_TABELA_DESC'
      Origin = 'MAIL_TABELA_DESC'
      Size = 50
    end
    object fdqryPESQUISA_ASSUNTO_EMAILMAIL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MAIL_STATUS'
      Origin = 'MAIL_STATUS'
      Size = 1
    end
  end
  object dsPESQUISA_ASSUNTO_EMAIL: TDataSource
    DataSet = fdqryPESQUISA_ASSUNTO_EMAIL
    Left = 280
    Top = 152
  end
  object fdqryTB_ASSUNTO_EMAIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsAssuntoEmail
    SQL.Strings = (
      'select '
      '    tb_assunto_email.*'
      'from tb_assunto_email'
      'where'
      'tb_assunto_email.mail_id = :mail_id')
    Left = 96
    Top = 216
    ParamData = <
      item
        Name = 'MAIL_ID'
        DataType = ftLargeint
        ParamType = ptInput
        Value = Null
      end>
    object fdqryTB_ASSUNTO_EMAILMAIL_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MAIL_ID'
      Origin = 'MAIL_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryTB_ASSUNTO_EMAILMAIL_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'MAIL_ASSUNTO'
      Origin = 'MAIL_ASSUNTO'
      Size = 200
    end
    object fdqryTB_ASSUNTO_EMAILMAIL_MENSAGEM: TStringField
      DisplayLabel = 'Mensagem'
      FieldName = 'MAIL_MENSAGEM'
      Origin = 'MAIL_MENSAGEM'
      Size = 5000
    end
    object fdqryTB_ASSUNTO_EMAILMAIL_TABELA: TStringField
      DisplayLabel = 'Tabela'
      FieldName = 'MAIL_TABELA'
      Origin = 'MAIL_TABELA'
      Size = 50
    end
    object fdqryTB_ASSUNTO_EMAILMAIL_TABELA_DESC: TStringField
      DisplayLabel = 'Tela'
      FieldName = 'MAIL_TABELA_DESC'
      Origin = 'MAIL_TABELA_DESC'
      Size = 50
    end
    object fdqryTB_ASSUNTO_EMAILMAIL_STATUS: TStringField
      DisplayLabel = 'Status'
      FieldName = 'MAIL_STATUS'
      Origin = 'MAIL_STATUS'
      Size = 1
    end
  end
  object dsTB_ASSUNTO_EMAIL: TDataSource
    DataSet = fdqryTB_ASSUNTO_EMAIL
    Left = 96
    Top = 264
  end
end
