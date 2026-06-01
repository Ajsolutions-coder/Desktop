object DMParmaService: TDMParmaService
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
  OnPause = ServicePause
  OnShutdown = ServiceShutdown
  OnStart = ServiceStart
  Height = 505
  Width = 861
  object tmrLigaDesliga: TTimer
    Enabled = False
    OnTimer = tmrLigaDesligaTimer
    Left = 416
    Top = 240
  end
end
