object DMImportarDados: TDMImportarDados
  Height = 549
  Width = 895
  object fdconBaseParmasoft: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Protocol=TCPIP'
      'Server=thiago'
      'CharacterSet=WIN1252'
      'Database=D:\Jailma\DADOS.FDB'
      'DriverID=FB')
    LoginPrompt = False
    Transaction = fdtrnsBaseParmasoft
    Left = 72
    Top = 32
  end
  object fdtrnsBaseParmasoft: TFDTransaction
    Options.AutoStop = False
    Connection = fdconBaseParmasoft
    Left = 204
    Top = 32
  end
  object fdwcrsrBaseParmasoft: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 206
    Top = 96
  end
  object fdInkBaseParmasoft: TFDPhysFBDriverLink
    DriverID = 'FB'
    VendorLib = 'C:\Program Files (x86)\Firebird\Firebird_2_5\bin\fbclient.dll'
    Left = 72
    Top = 96
  end
end
