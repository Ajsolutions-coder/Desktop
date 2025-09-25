object DMGrafico: TDMGrafico
  OldCreateOrder = False
  Height = 442
  Width = 632
  object fdtrnsGrafico: TFDTransaction
    Options.AutoStop = False
    Connection = DMBase.fdconBase
    Left = 56
    Top = 32
  end
  object fdmGrafico: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 152
    Top = 32
    object fdqryGraficoGRA_LABELS: TStringField
      FieldName = 'GRA_LABELS'
      Size = 50
    end
    object fdqryGraficoGRA_BAR: TCurrencyField
      FieldName = 'GRA_BAR'
    end
    object fdqryGraficoGRA_PIE: TCurrencyField
      FieldName = 'GRA_PIE'
    end
    object fdqryGraficoGRA_X: TCurrencyField
      FieldName = 'GRA_X'
    end
  end
end
