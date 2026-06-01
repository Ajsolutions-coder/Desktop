object DMSimple: TDMSimple
  Height = 480
  Width = 640
  object fdtrnsBase: TFDTransaction
    Options.Isolation = xiReadCommitted
    Connection = fdconBase
    Left = 184
    Top = 32
  end
  object fdconBase: TFDConnection
    Params.Strings = (
      'User_Name=SYSDBA'
      'Password=masterkey'
      'CharacterSet=WIN1252'
      'IBAdvanced=lock_timeout=10'
      'Server=localhost'
      'Protocol=TCPIP'
      'DriverID=FB')
    FormatOptions.AssignedValues = [fvMapRules, fvMaxBcdPrecision]
    FormatOptions.OwnMapRules = True
    FormatOptions.MapRules = <
      item
        SourceDataType = dtInt64
        TargetDataType = dtInt32
      end
      item
        SourceDataType = dtFmtBCD
        TargetDataType = dtBCD
      end>
    FormatOptions.MaxBcdPrecision = 20
    UpdateOptions.AssignedValues = [uvLockMode, uvLockPoint, uvLockWait]
    TxOptions.Isolation = xiReadCommitted
    ConnectedStoredUsage = [auDesignTime]
    LoginPrompt = False
    Transaction = fdtrnsBase
    Left = 80
    Top = 32
  end
  object fdlnkBase: TFDPhysFBDriverLink
    DriverID = 'FB'
    VendorLib = 'C:\Program Files (x86)\Firebird\Firebird_5_0\fbclient.dll'
    Left = 72
    Top = 96
  end
  object fdwcrsrBase: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 186
    Top = 96
  end
end
