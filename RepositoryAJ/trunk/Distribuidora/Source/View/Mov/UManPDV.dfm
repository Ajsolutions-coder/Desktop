object frmManPDV: TfrmManPDV
  Left = 0
  Top = 0
  Caption = 'Venda'
  ClientHeight = 852
  ClientWidth = 1497
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  WindowState = wsMaximized
  TextHeight = 15
  object ACBrEnterTab: TACBrEnterTab
    Left = 144
    Top = 136
  end
  object tmr1: TTimer
    Interval = 300
    OnTimer = tmr1Timer
    Left = 688
    Top = 384
  end
  object tmrHora: TTimer
    OnTimer = tmrHoraTimer
    Left = 904
    Top = 352
  end
end
