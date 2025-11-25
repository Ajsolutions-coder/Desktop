object DMLicencas: TDMLicencas
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 322
  Width = 936
  object fdqryLISTA_CLIENTES: TFDQuery
    Connection = fdconBaseLicencas
    Transaction = fdtrnsBase
    SQL.Strings = (
      'SELECT '
      '  clientes.CLI_CNPJ_CPF,'
      '  clientes.CLI_STATUS,'
      '  clientes.CLI_DT_LANCAMENTO,'
      '  clientes.CLI_VALIDADE,'
      '  clientes.CLI_ULTIMO_ACESSO,'
      '  clientes.CLI_ENDERECO,'
      '  clientes.CLI_NUMERO,'
      '  clientes.CLI_IE,'
      '  clientes.CLI_BAIRRO,'
      '  clientes.CLI_CIDADE,'
      '  clientes.CLI_UF,'
      '  clientes.CLI_CEP,'
      '  clientes.CLI_TELEFONE,'
      '  clientes.CLI_CELULAR,'
      '  clientes.CLI_EMAIL,'
      '  clientes.CLI_CRT,'
      '  clientes.CLI_TIPO,'
      '  clientes.CLI_CONTATO,'
      '  clientes.CLI_SISTEMA,'
      '  clientes.CLI_VERSAO,'
      '  clientes.CLI_NOME,'
      '  clientes.CLI_FANTASIA,'
      '  clientes.CLI_SELECIONADO,'
      '  clientes.CLI_REVENDA,'
      '  revenda.REV_NOME                                 '
      'FROM clientes'
      
        '  LEFT OUTER JOIN revenda ON (clientes.CLI_REVENDA = revenda.REV' +
        '_ID)'
      'WHERE'
      '    (coalesce(clientes.CLI_TIPO_CLIENTE, '#39'R'#39') = '#39'R'#39')')
    Left = 208
    Top = 32
    object fdqryLISTA_CLIENTESCLI_CNPJ_CPF: TStringField
      DisplayLabel = 'CNPJ'
      FieldName = 'CLI_CNPJ_CPF'
      Origin = 'CLI_CNPJ_CPF'
      ProviderFlags = [pfInUpdate, pfInWhere, pfInKey]
      Required = True
      Size = 14
    end
    object fdqryLISTA_CLIENTESCLI_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'CLI_STATUS'
      Origin = 'CLI_STATUS'
      Size = 1
    end
    object fdqryLISTA_CLIENTESCLI_DT_LANCAMENTO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data e Hora registro'
      FieldName = 'CLI_DT_LANCAMENTO'
      Origin = 'CLI_DT_LANCAMENTO'
    end
    object fdqryLISTA_CLIENTESCLI_VALIDADE: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Validade'
      FieldName = 'CLI_VALIDADE'
      Origin = 'CLI_VALIDADE'
    end
    object fdqryLISTA_CLIENTESCLI_ENDERECO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Endere'#231'o'
      FieldName = 'CLI_ENDERECO'
      Origin = 'CLI_ENDERECO'
      Size = 100
    end
    object fdqryLISTA_CLIENTESCLI_NUMERO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'N'#250'mero'
      FieldName = 'CLI_NUMERO'
      Origin = 'CLI_NUMERO'
      Size = 10
    end
    object fdqryLISTA_CLIENTESCLI_BAIRRO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Bairro'
      FieldName = 'CLI_BAIRRO'
      Origin = 'CLI_BAIRRO'
      Size = 50
    end
    object fdqryLISTA_CLIENTESCLI_CIDADE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Cidade'
      FieldName = 'CLI_CIDADE'
      Origin = 'CLI_CIDADE'
      Size = 80
    end
    object fdqryLISTA_CLIENTESCLI_UF: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'UF'
      FieldName = 'CLI_UF'
      Origin = 'CLI_UF'
      Size = 2
    end
    object fdqryLISTA_CLIENTESCLI_CEP: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CEP'
      FieldName = 'CLI_CEP'
      Origin = 'CLI_CEP'
      Size = 10
    end
    object fdqryLISTA_CLIENTESCLI_TELEFONE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Telefone'
      FieldName = 'CLI_TELEFONE'
      Origin = 'CLI_TELEFONE'
    end
    object fdqryLISTA_CLIENTESCLI_CELULAR: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Celular'
      FieldName = 'CLI_CELULAR'
      Origin = 'CLI_CELULAR'
    end
    object fdqryLISTA_CLIENTESCLI_EMAIL: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'E-mail'
      FieldName = 'CLI_EMAIL'
      Origin = 'CLI_EMAIL'
      Size = 50
    end
    object fdqryLISTA_CLIENTESCLI_CRT: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'CRT'
      FieldName = 'CLI_CRT'
      Origin = 'CLI_CRT'
    end
    object fdqryLISTA_CLIENTESCLI_TIPO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo'
      FieldName = 'CLI_TIPO'
      Origin = 'CLI_TIPO'
      Size = 1
    end
    object fdqryLISTA_CLIENTESCLI_CONTATO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Contato'
      FieldName = 'CLI_CONTATO'
      Origin = 'CLI_CONTATO'
      Size = 50
    end
    object fdqryLISTA_CLIENTESCLI_VERSAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vers'#227'o'
      FieldName = 'CLI_VERSAO'
      Origin = 'CLI_VERSAO'
    end
    object fdqryLISTA_CLIENTESCLI_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Raz'#227'o Social'
      FieldName = 'CLI_NOME'
      Origin = 'CLI_NOME'
      Size = 100
    end
    object fdqryLISTA_CLIENTESCLI_FANTASIA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome Fantasia'
      FieldName = 'CLI_FANTASIA'
      Origin = 'CLI_FANTASIA'
      Size = 100
    end
    object fdqryLISTA_CLIENTESCLI_IE: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Inscri'#231#227'o Estadual'
      FieldName = 'CLI_IE'
      Origin = 'CLI_IE'
      Size = 18
    end
    object fdqryLISTA_CLIENTESCLI_ULTIMO_ACESSO: TSQLTimeStampField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Data hora '#250'ltimo acesso'
      FieldName = 'CLI_ULTIMO_ACESSO'
      Origin = 'CLI_ULTIMO_ACESSO'
    end
    object fdqryLISTA_CLIENTESCLI_SISTEMA: TStringField
      DisplayLabel = 'Sistema'
      FieldName = 'CLI_SISTEMA'
      Origin = 'CLI_SISTEMA'
      Required = True
      Size = 50
    end
    object fdqryLISTA_CLIENTESCLI_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sel.'
      FieldName = 'CLI_SELECIONADO'
      Origin = 'CLI_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_CLIENTESCLI_REVENDA: TIntegerField
      AutoGenerateValue = arDefault
      FieldName = 'CLI_REVENDA'
      Origin = 'CLI_REVENDA'
    end
  end
  object dsLISTA_CLIENTES: TDataSource
    DataSet = fdqryLISTA_CLIENTES
    Left = 208
    Top = 96
  end
  object fdconBaseLicencas: TFDConnection
    Params.Strings = (
      'Database=parmatech'
      'User_Name=parmatech'
      'Server=mysql.parmatech.com.br'
      'ReadTimeout=20000'
      'WriteTimeout=20000'
      'LoginTimeout=20000'
      'Password=parmaseriais'
      'DriverID=MySQL')
    ResourceOptions.AssignedValues = [rvAutoReconnect]
    ResourceOptions.AutoReconnect = True
    LoginDialog = FDGUIxLoginDialog1
    LoginPrompt = False
    Transaction = fdtrnsBase
    Left = 64
    Top = 32
  end
  object FDGUIxLoginDialog1: TFDGUIxLoginDialog
    Provider = 'Forms'
    Caption = 'Login Licen'#231'as'
    VisibleItems.Strings = (
      'Password')
    Left = 72
    Top = 232
  end
  object fdconTestarConexao: TFDConnection
    Params.Strings = (
      'Database=parmatech'
      'User_Name=parmatech'
      'Server=mysql.parmatech.com.br'
      'Password=parmaseriais'
      'DriverID=MySQL')
    LoginDialog = FDGUIxLoginDialog1
    Transaction = fdtrnsBase
    Left = 72
    Top = 168
  end
  object fdtrnsBase: TFDTransaction
    Connection = fdconBaseLicencas
    Left = 208
    Top = 232
  end
  object fdwcrsrBase: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 210
    Top = 168
  end
  object fdlinkLicencas: TFDPhysMySQLDriverLink
    DriverID = 'MySQL'
    VendorLib = 
      'E:\Repositorio_Nuvem\trunk\ParmaBackup\Bin_Retaguarda\libmysql.d' +
      'll'
    Left = 64
    Top = 96
  end
  object fdqryLISTA_MSG_SISTEMA: TFDQuery
    Connection = fdconBaseLicencas
    Transaction = fdtrnsBase
    SQL.Strings = (
      'SELECT '
      '  msg_sistema.MSG_ID,'
      '  msg_sistema.MSG_DT_INICIAL,'
      '  msg_sistema.MSG_DT_FINAL,'
      '  msg_sistema.MSG_TIPO_SISTEMA,'
      '  msg_sistema.MSG_STATUS,'
      '  msg_sistema.MSG_DESCRICAO,'
      '  msg_sistema.MSG_SELECIONADO,'
      '  msg_sistema.MSG_REVENDA,'
      
        '  CASE WHEN COALESCE(msg_sistema.MSG_REVENDA, 0) > 0 THEN revend' +
        'a.REV_NOME  '
      
        '                                                     ELSE '#39'TODOS' +
        #39
      
        '  END AS REV_NOME                                               ' +
        '     '
      'FROM msg_sistema'
      
        '   LEFT OUTER JOIN revenda ON (msg_sistema.MSG_REVENDA = revenda' +
        '.REV_ID)  '
      'ORDER BY'
      '  msg_sistema.MSG_ID DESC')
    Left = 352
    Top = 32
    object fdqryLISTA_MSG_SISTEMAMSG_ID: TFDAutoIncField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'MSG_ID'
      Origin = 'MSG_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object fdqryLISTA_MSG_SISTEMAMSG_DT_INICIAL: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Inicial'
      FieldName = 'MSG_DT_INICIAL'
      Origin = 'MSG_DT_INICIAL'
    end
    object fdqryLISTA_MSG_SISTEMAMSG_DT_FINAL: TDateField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Dt. Final'
      FieldName = 'MSG_DT_FINAL'
      Origin = 'MSG_DT_FINAL'
    end
    object fdqryLISTA_MSG_SISTEMAMSG_TIPO_SISTEMA: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Tipo Sistema'
      FieldName = 'MSG_TIPO_SISTEMA'
      Origin = 'MSG_TIPO_SISTEMA'
      Size = 2
    end
    object fdqryLISTA_MSG_SISTEMAMSG_STATUS: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      FieldName = 'MSG_STATUS'
      Origin = 'MSG_STATUS'
      Size = 1
    end
    object fdqryLISTA_MSG_SISTEMAMSG_DESCRICAO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Descri'#231#227'o'
      FieldName = 'MSG_DESCRICAO'
      Origin = 'MSG_DESCRICAO'
      Size = 2000
    end
    object fdqryLISTA_MSG_SISTEMAMSG_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Sel.'
      FieldName = 'MSG_SELECIONADO'
      Origin = 'MSG_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_MSG_SISTEMAMSG_REVENDA: TIntegerField
      AutoGenerateValue = arDefault
      DisplayLabel = 'C'#243'd.'
      FieldName = 'MSG_REVENDA'
      Origin = 'MSG_REVENDA'
    end
    object fdqryLISTA_MSG_SISTEMAREV_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Revenda'
      FieldName = 'REV_NOME'
      Origin = 'REV_NOME'
      ProviderFlags = []
      ReadOnly = True
      Size = 100
    end
  end
  object dsLISTA_MSG_SISTEMA: TDataSource
    DataSet = fdqryLISTA_MSG_SISTEMA
    Left = 352
    Top = 96
  end
  object fdqryLISTA_REVENDA: TFDQuery
    Connection = fdconBaseLicencas
    Transaction = fdtrnsBase
    SQL.Strings = (
      'SELECT '
      '  revenda.REV_ID,'
      '  revenda.REV_NOME,'
      '  revenda.REV_SELECIONADO,'
      '  revenda.REV_STATUS'
      'FROM revenda'
      'ORDER BY revenda.REV_NOME')
    Left = 500
    Top = 32
    object fdqryLISTA_REVENDAREV_ID: TFDAutoIncField
      FieldName = 'REV_ID'
      Origin = 'REV_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object fdqryLISTA_REVENDAREV_NOME: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REV_NOME'
      Origin = 'REV_NOME'
      Size = 100
    end
    object fdqryLISTA_REVENDAREV_SELECIONADO: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REV_SELECIONADO'
      Origin = 'REV_SELECIONADO'
      Size = 1
    end
    object fdqryLISTA_REVENDAREV_STATUS: TStringField
      AutoGenerateValue = arDefault
      FieldName = 'REV_STATUS'
      Origin = 'REV_STATUS'
      Size = 1
    end
  end
  object dsLISTA_REVENDA: TDataSource
    DataSet = fdqryLISTA_REVENDA
    Left = 500
    Top = 96
  end
  object fdqryPESQUISA_REVENDA: TFDQuery
    Connection = fdconBaseLicencas
    Transaction = fdtrnsBase
    SQL.Strings = (
      'SELECT '
      '  revenda.REV_ID,'
      '  revenda.REV_NOME'
      'FROM revenda'
      'WHERE'
      '  revenda.REV_STATUS = '#39'A'#39
      'ORDER BY'
      '  revenda.REV_NOME')
    Left = 352
    Top = 168
    object fdqryPESQUISA_REVENDAREV_ID: TFDAutoIncField
      DisplayLabel = 'C'#243'digo'
      FieldName = 'REV_ID'
      Origin = 'REV_ID'
      ProviderFlags = [pfInWhere, pfInKey]
      ReadOnly = True
    end
    object fdqryPESQUISA_REVENDAREV_NOME: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Nome'
      FieldName = 'REV_NOME'
      Origin = 'REV_NOME'
      Size = 100
    end
  end
  object dsPESQUISA_REVENDA: TDataSource
    DataSet = fdqryPESQUISA_REVENDA
    Left = 352
    Top = 232
  end
end
