object DMParmaBackupService: TDMParmaBackupService
  OldCreateOrder = False
  Dependencies = <
    item
      Name = 'FirebirdServerFirebird25'
      IsGroup = False
    end
    item
      Name = 'FirebirdServerFirebird30'
      IsGroup = False
    end>
  DisplayName = 'Servi'#231'o de Backup ParmaBackup'
  Interactive = True
  BeforeInstall = ServiceBeforeInstall
  AfterInstall = ServiceAfterInstall
  OnExecute = ServiceExecute
  Height = 440
  Width = 706
  object tmrLigaDesliga: TTimer
    Enabled = False
    OnTimer = tmrLigaDesligaTimer
    Left = 344
    Top = 192
  end
end
