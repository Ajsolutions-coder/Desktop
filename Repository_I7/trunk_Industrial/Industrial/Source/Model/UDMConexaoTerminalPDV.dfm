object DMConexaoTerminalPDV: TDMConexaoTerminalPDV
  OldCreateOrder = False
  Height = 275
  Width = 489
  object fdwcrsrBase: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 186
    Top = 96
  end
  object fdtrnsTerminal: TFDTransaction
    Options.AutoStop = False
    Connection = fdconTerminal
    Left = 184
    Top = 32
  end
  object fdlnkBase: TFDPhysFBDriverLink
    DriverID = 'FB'
    VendorLib = 'C:\Program Files (x86)\Firebird\Firebird_2_5\bin\fbclient.dll'
    Left = 72
    Top = 96
  end
  object fdconTerminal: TFDConnection
    Params.Strings = (
      'Database=e:\DADOS\DESENVOLVIMENTO\DADOS.FDB'
      'User_Name=SYSDBA'
      'Password=masterkey'
      'Protocol=TCPIP'
      'Server=192.168.1.201'
      'CharacterSet=WIN1252'
      'DriverID=FB')
    LoginPrompt = False
    Transaction = fdtrnsTerminal
    Left = 72
    Top = 32
  end
end
