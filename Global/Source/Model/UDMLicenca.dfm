object DMLicenca: TDMLicenca
  OldCreateOrder = False
  Height = 461
  Width = 925
  object fdconBaseLicencas: TFDConnection
    Params.Strings = (
      'DriverID=MySQL')
    LoginDialog = FDGUIxLoginDialog
    Left = 72
    Top = 32
  end
  object fdlinkBaseLicenca: TFDPhysMySQLDriverLink
    Left = 72
    Top = 88
  end
  object FDGUIxLoginDialog: TFDGUIxLoginDialog
    Provider = 'Forms'
    Left = 72
    Top = 152
  end
  object FDGUIxWaitCursor: TFDGUIxWaitCursor
    Provider = 'Forms'
    Left = 72
    Top = 208
  end
end
