object DMCaixaEmail: TDMCaixaEmail
  OldCreateOrder = False
  Height = 399
  Width = 684
  object fdtrnsCaixaEmail: TFDTransaction
    Connection = DMBase.fdconBase
    Left = 72
    Top = 24
  end
  object fdqryLISTA_CX_EMAIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCaixaEmail
    SQL.Strings = (
      'select'
      '  tb_caixa_email.cxe_id,'
      '  tb_caixa_email.cxe_data_envio,'
      '  tb_caixa_email.cxe_assunto,'
      '  tb_usuario.usu_nome'
      'from tb_caixa_email'
      
        '   left outer join tb_usuario on (tb_caixa_email.cxe_usuario = t' +
        'b_usuario.usu_id)'
      'where'
      '   ('
      '      (tb_caixa_email.cxe_empresa = :cxe_empresa)'
      '   )'
      'order by tb_caixa_email.cxe_id, tb_caixa_email.cxe_data_envio'
      '')
    Left = 72
    Top = 79
    ParamData = <
      item
        Name = 'CXE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_CX_EMAILCXE_ID: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CXE_ID'
      Origin = 'CXE_ID'
      Required = True
    end
    object fdqryLISTA_CX_EMAILCXE_DATA_ENVIO: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data de Envio'
      FieldName = 'CXE_DATA_ENVIO'
      Origin = 'CXE_DATA_ENVIO'
    end
    object fdqryLISTA_CX_EMAILCXE_ASSUNTO: TStringField
      DisplayLabel = 'Assunto'
      FieldName = 'CXE_ASSUNTO'
      Origin = 'CXE_ASSUNTO'
      Size = 255
    end
    object fdqryLISTA_CX_EMAILUSU_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Respons'#225'vel'
      FieldName = 'USU_NOME'
      Origin = 'USU_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 80
    end
  end
  object dsLISTA_CX_EMAIL: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CX_EMAIL
    Left = 72
    Top = 127
  end
  object fdqryTB_CX_EMAIL: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCaixaEmail
    SQL.Strings = (
      'select '
      '    tb_caixa_email.cxe_empresa,'
      '    tb_caixa_email.cxe_id,'
      '    tb_caixa_email.cxe_email,'
      '    tb_caixa_email.cxe_data_envio,'
      '    tb_caixa_email.cxe_usuario,'
      '    tb_caixa_email.cxe_assunto'
      'from tb_caixa_email'
      'where '
      '   ('
      '      (tb_caixa_email.cxe_empresa = :cxe_empresa)'
      '   and '
      '      (tb_caixa_email.cxe_id = :cxe_id)'
      '   )')
    Left = 221
    Top = 79
    ParamData = <
      item
        Name = 'CXE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end
      item
        Name = 'CXE_ID'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryTB_CX_EMAILCXE_EMPRESA: TIntegerField
      FieldName = 'CXE_EMPRESA'
      Origin = 'CXE_EMPRESA'
      Required = True
    end
    object fdqryTB_CX_EMAILCXE_ID: TIntegerField
      FieldName = 'CXE_ID'
      Origin = 'CXE_ID'
      Required = True
    end
    object fdqryTB_CX_EMAILCXE_EMAIL: TStringField
      FieldName = 'CXE_EMAIL'
      Origin = 'CXE_EMAIL'
      Size = 5000
    end
    object fdqryTB_CX_EMAILCXE_DATA_ENVIO: TSQLTimeStampField
      FieldName = 'CXE_DATA_ENVIO'
      Origin = 'CXE_DATA_ENVIO'
    end
    object fdqryTB_CX_EMAILCXE_USUARIO: TIntegerField
      FieldName = 'CXE_USUARIO'
      Origin = 'CXE_USUARIO'
    end
    object fdqryTB_CX_EMAILCXE_ASSUNTO: TStringField
      FieldName = 'CXE_ASSUNTO'
      Origin = 'CXE_ASSUNTO'
      Size = 255
    end
  end
  object dsTB_CX_EMAIL: TDataSource
    AutoEdit = False
    DataSet = fdqryTB_CX_EMAIL
    Left = 221
    Top = 127
  end
  object fdqryLISTA_ENVIADOS: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCaixaEmail
    SQL.Strings = (
      'select '
      '    tb_caixa_email_enviados.cxee_cliente,'
      '    tb_cliente.cli_rsocial_nome,'
      '    lower(tb_cliente.cli_email) as cli_email,'
      '    tb_caixa_email_enviados.cxee_enviado'
      'from tb_caixa_email_enviados'
      
        '   left outer join tb_cliente on (tb_cliente.cli_empresa = tb_ca' +
        'ixa_email_enviados.cxee_empresa) and (tb_cliente.cli_id = tb_cai' +
        'xa_email_enviados.cxee_cliente)'
      'where '
      '   ('
      '      (tb_caixa_email_enviados.cxee_empresa = :cxee_empresa)'
      '   and '
      
        '      (tb_caixa_email_enviados.cxee_caixa_email = :cxee_caixa_em' +
        'ail)'
      '   )'
      'order by tb_cliente.cli_rsocial_nome')
    Left = 72
    Top = 176
    ParamData = <
      item
        Name = 'CXEE_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
      end
      item
        Name = 'CXEE_CAIXA_EMAIL'
        DataType = ftInteger
        ParamType = ptInput
      end>
    object fdqryLISTA_ENVIADOSCXEE_CLIENTE: TIntegerField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'CXEE_CLIENTE'
      Origin = 'CXEE_CLIENTE'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_ENVIADOSCLI_RSOCIAL_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cliente'
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
    object fdqryLISTA_ENVIADOSCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'E-Mail'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      ProviderFlags = []
      ReadOnly = True
      Size = 50
    end
    object fdqryLISTA_ENVIADOSCXEE_ENVIADO: TStringField
      Alignment = taCenter
      FieldName = 'CXEE_ENVIADO'
      Origin = 'CXEE_ENVIADO'
      Size = 1
    end
  end
  object dsLISTA_ENVIADOS: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_ENVIADOS
    Left = 72
    Top = 224
  end
  object fdqryLISTA_CLIENTES: TFDQuery
    Connection = DMBase.fdconBase
    Transaction = fdtrnsCaixaEmail
    SQL.Strings = (
      'select '
      '    tb_cliente.cli_id,'
      '    tb_cliente.cli_rsocial_nome,'
      '    lower(tb_cliente.cli_email) as cli_email'
      'from tb_cliente'
      'where'
      '  ('
      '   (tb_cliente.cli_empresa = :cli_empresa)'
      '   and'
      '   (tb_cliente.cli_status <> '#39'I'#39')'
      '   and'
      '   (coalesce(tb_cliente.cli_email, '#39#39') <> '#39#39')'
      '  )')
    Left = 360
    Top = 79
    ParamData = <
      item
        Name = 'CLI_EMPRESA'
        DataType = ftInteger
        ParamType = ptInput
        Value = Null
      end>
    object fdqryLISTA_CLIENTESCLI_ID: TIntegerField
      FieldName = 'CLI_ID'
      Origin = 'CLI_ID'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
    end
    object fdqryLISTA_CLIENTESCLI_RSOCIAL_NOME: TStringField
      FieldName = 'CLI_RSOCIAL_NOME'
      Origin = 'CLI_RSOCIAL_NOME'
      Size = 100
    end
    object fdqryLISTA_CLIENTESCLI_EMAIL: TStringField
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
  end
  object dsLISTA_CLIENTES: TDataSource
    AutoEdit = False
    DataSet = fdqryLISTA_CLIENTES
    Left = 360
    Top = 127
  end
  object AcBrMail: TACBrMail
    Host = '127.0.0.1'
    Port = '25'
    SetSSL = False
    SetTLS = False
    Attempts = 3
    DefaultCharset = UTF_8
    IDECharset = CP1252
    Left = 72
    Top = 275
  end
end
